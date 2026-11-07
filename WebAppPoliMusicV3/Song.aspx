<%@ Page Title="Canciones" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Song.aspx.cs" Inherits="WebAppPoliMusicV3.Song" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main class="pm-song" aria-labelledby="songTitle">

        <!-- ================= Cabecera tipo playlist ================= -->
        <header class="pm-hero">
            <div class="pm-hero-cover" aria-hidden="true">&#9835;</div>
            <div class="pm-hero-body">
                <p class="pm-eyebrow">Playlist &middot; Tu biblioteca</p>
                <h1 id="songTitle" class="pm-hero-title">Canciones</h1>
                <p class="pm-hero-meta">
                    <asp:Label ID="lblUserName" runat="server" />
                    <span class="pm-dot" aria-hidden="true">&middot;</span>
                    <asp:Label ID="lblTotalSongs" runat="server" Text="0" /> canciones
                    <span class="pm-dot" aria-hidden="true">&middot;</span>
                    <asp:Label ID="lblTotalPlays" runat="server" Text="0" /> reproducciones
                </p>
            </div>
        </header>

        <p class="pm-status" role="status"><asp:Label ID="lblMessage" runat="server" /></p>

        <!-- ================= Listado ================= -->
        <section class="pm-panel" aria-labelledby="listTitle">
            <h2 id="listTitle" class="pm-visually-hidden">Listado de canciones</h2>

            <asp:GridView ID="gvSongs" runat="server"
                AutoGenerateColumns="false"
                CssClass="pm-tracks"
                GridLines="None"
                UseAccessibleHeader="true"
                EmptyDataText="No hay canciones registradas en TBL_SONG.">
                <EmptyDataRowStyle CssClass="pm-empty" />
                <Columns>

                    <asp:TemplateField HeaderText="#" HeaderStyle-CssClass="pm-col-rank" ItemStyle-CssClass="pm-col-rank">
                        <ItemTemplate>
                            <span class="pm-rank"><%# Container.DataItemIndex + 1 %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Canción" HeaderStyle-CssClass="pm-col-song" ItemStyle-CssClass="pm-col-song">
                        <ItemTemplate>
                            <div class="pm-song-cell">
                                <span class='pm-cover <%# CoverClass(Container.DataItemIndex) %>' aria-hidden="true"><%# Initial(Eval("SONG_NAME")) %></span>
                                <span class="pm-song-name"><%# SongName(Eval("SONG_NAME")) %></span>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Artista" HeaderStyle-CssClass="pm-col-artist" ItemStyle-CssClass="pm-col-artist">
                        <ItemTemplate>
                            <span class="pm-muted"><%# ArtistText(Eval("ARTISTS")) %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Álbum" HeaderStyle-CssClass="pm-col-album" ItemStyle-CssClass="pm-col-album">
                        <ItemTemplate>
                            <span class="pm-muted"><%# AlbumText(Eval("ALBUMS")) %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Reproducciones" HeaderStyle-CssClass="pm-col-plays" ItemStyle-CssClass="pm-col-plays">
                        <ItemTemplate>
                            <span class="pm-plays"><%# PlaysText(Eval("PLAYS")) %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Escuchar" HeaderStyle-CssClass="pm-col-play" ItemStyle-CssClass="pm-col-play">
                        <ItemTemplate>
                            <div class="pm-play-cell">
                                <button type="button" class="pm-row-play" data-play
                                        aria-label='<%# PlayLabel(Eval("SONG_NAME")) %>'
                                        aria-pressed="false">
                                    <svg class="pm-icon-play" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M8 5v14l11-7z" /></svg>
                                    <svg class="pm-icon-pause" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M7 5h4v14H7zM13 5h4v14h-4z" /></svg>
                                </button>
                                <audio class="pm-audio" preload="none"
                                       src='<%# AudioUrl(Eval("SONG_PATH")) %>'
                                       data-title='<%# SongName(Eval("SONG_NAME")) %>'
                                       data-artist='<%# ArtistText(Eval("ARTISTS")) %>'
                                       data-cover='<%# CoverClass(Container.DataItemIndex) %>'
                                       data-letter='<%# Initial(Eval("SONG_NAME")) %>'>
                                </audio>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
            </asp:GridView>
        </section>

    </main>

    <!-- ================= Reproductor inferior ================= -->
    <div id="pmPlayer" class="pm-player" role="region" aria-label="Reproductor de música">

        <div class="pm-player-track">
            <div id="pmCover" class="pm-cover pm-player-cover pm-cover-1" aria-hidden="true">
                <span id="pmCoverLetter">&#9835;</span>
            </div>
            <div class="pm-player-meta" aria-live="polite">
                <span id="pmTrackTitle" class="pm-player-title">Sin reproducción</span>
                <span id="pmTrackArtist" class="pm-player-artist">Elige una canción de la lista</span>
            </div>
        </div>

        <div class="pm-player-center">
            <div class="pm-player-buttons">
                <button id="pmPrev" type="button" class="pm-btn-icon" aria-label="Canción anterior">
                    <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M6 6h2v12H6zm3.5 6L18 18V6z" /></svg>
                </button>
                <button id="pmPlay" type="button" class="pm-btn-play" aria-label="Reproducir" aria-pressed="false">
                    <svg class="pm-icon-play" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M8 5v14l11-7z" /></svg>
                    <svg class="pm-icon-pause" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M7 5h4v14H7zM13 5h4v14h-4z" /></svg>
                </button>
                <button id="pmNext" type="button" class="pm-btn-icon" aria-label="Canción siguiente">
                    <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M16 6h2v12h-2zM6 18l8.5-6L6 6z" /></svg>
                </button>
            </div>
            <div class="pm-player-progress">
                <span id="pmCurrent" class="pm-time">0:00</span>
                <input id="pmSeek" class="pm-range" type="range" min="0" max="100" step="0.1" value="0" aria-label="Progreso de la canción" />
                <span id="pmDuration" class="pm-time">0:00</span>
            </div>
        </div>

        <div class="pm-player-right">
            <button id="pmMute" type="button" class="pm-btn-icon" aria-label="Silenciar" aria-pressed="false">
                <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M4 9v6h4l5 4V5L8 9H4zm12.5 3a4.5 4.5 0 0 0-2.5-4v8a4.5 4.5 0 0 0 2.5-4z" /></svg>
            </button>
            <input id="pmVolume" class="pm-range pm-range-vol" type="range" min="0" max="100" step="1" value="80" aria-label="Volumen" />
        </div>

    </div>

    <script type="text/javascript">
        (function () {
            "use strict";

            var audios = Array.prototype.slice.call(document.querySelectorAll(".pm-audio"));
            if (audios.length === 0) {
                return;
            }

            var bar = document.getElementById("pmPlayer");
            var btnPlay = document.getElementById("pmPlay");
            var btnPrev = document.getElementById("pmPrev");
            var btnNext = document.getElementById("pmNext");
            var btnMute = document.getElementById("pmMute");
            var seek = document.getElementById("pmSeek");
            var volume = document.getElementById("pmVolume");
            var elTitle = document.getElementById("pmTrackTitle");
            var elArtist = document.getElementById("pmTrackArtist");
            var elCover = document.getElementById("pmCover");
            var elLetter = document.getElementById("pmCoverLetter");
            var elCurrent = document.getElementById("pmCurrent");
            var elDuration = document.getElementById("pmDuration");

            var current = null;
            var currentIndex = -1;
            var seeking = false;

            function formatTime(seconds) {
                if (!isFinite(seconds) || seconds < 0) {
                    seconds = 0;
                }
                var minutes = Math.floor(seconds / 60);
                var rest = Math.floor(seconds % 60);
                return minutes + ":" + (rest < 10 ? "0" + rest : rest);
            }

            function findRow(element) {
                var node = element;
                while (node && node.nodeType === 1) {
                    if (node.tagName && node.tagName.toLowerCase() === "tr") {
                        return node;
                    }
                    node = node.parentNode;
                }
                return null;
            }

            function updateBar(audio) {
                if (elTitle) {
                    elTitle.textContent = audio.getAttribute("data-title") || "Canción";
                }
                if (elArtist) {
                    elArtist.textContent = audio.getAttribute("data-artist") || "Artista desconocido";
                }
                if (elLetter) {
                    elLetter.textContent = audio.getAttribute("data-letter") || "♪";
                }
                if (elCover) {
                    elCover.className = "pm-cover pm-player-cover " + (audio.getAttribute("data-cover") || "pm-cover-1");
                }
            }

            function setPlayingState(isPlaying) {
                if (btnPlay) {
                    btnPlay.classList.toggle("is-playing", isPlaying);
                    btnPlay.setAttribute("aria-pressed", isPlaying ? "true" : "false");
                    btnPlay.setAttribute("aria-label", isPlaying ? "Pausar" : "Reproducir");
                }
                if (bar) {
                    bar.classList.toggle("is-active", isPlaying);
                }
            }

            function syncRows() {
                audios.forEach(function (audio) {
                    var row = findRow(audio);
                    if (!row) {
                        return;
                    }
                    var button = row.querySelector("[data-play]");
                    var isPlaying = (audio === current && !audio.paused);

                    row.classList.toggle("is-playing", isPlaying);

                    if (button) {
                        button.classList.toggle("is-playing", isPlaying);
                        button.setAttribute("aria-pressed", isPlaying ? "true" : "false");
                        button.setAttribute("aria-label",
                            (isPlaying ? "Pausar " : "Reproducir ") + (audio.getAttribute("data-title") || ""));
                    }
                });
            }

            function startTrack(index) {
                if (index < 0 || index >= audios.length) {
                    return;
                }

                audios.forEach(function (audio, position) {
                    if (position !== index && !audio.paused) {
                        audio.pause();
                    }
                });

                currentIndex = index;
                current = audios[index];

                if (elCurrent) { elCurrent.textContent = "0:00"; }
                if (elDuration) { elDuration.textContent = "0:00"; }
                if (seek) { seek.value = 0; }

                updateBar(current);

                var promise = current.play();
                if (promise && typeof promise.catch === "function") {
                    promise.catch(function () {
                        // El navegador puede bloquear la reproducción automática.
                        setPlayingState(false);
                    });
                }
            }

            function toggleTrack(index) {
                if (currentIndex === index && current) {
                    if (current.paused) {
                        current.play();
                    } else {
                        current.pause();
                    }
                    return;
                }
                startTrack(index);
            }

            audios.forEach(function (audio, index) {
                var row = findRow(audio);
                var button = row ? row.querySelector("[data-play]") : null;

                if (button) {
                    button.addEventListener("click", function () {
                        toggleTrack(index);
                    });
                }

                audio.addEventListener("play", function () {
                    audios.forEach(function (other) {
                        if (other !== audio && !other.paused) {
                            other.pause();
                        }
                    });

                    current = audio;
                    currentIndex = index;
                    updateBar(audio);
                    setPlayingState(true);
                    syncRows();
                });

                audio.addEventListener("pause", function () {
                    if (current === audio) {
                        setPlayingState(false);
                    }
                    syncRows();
                });

                audio.addEventListener("ended", function () {
                    if (index + 1 < audios.length) {
                        startTrack(index + 1);
                    } else {
                        setPlayingState(false);
                        syncRows();
                    }
                });

                audio.addEventListener("timeupdate", function () {
                    if (current !== audio || seeking) {
                        return;
                    }
                    var duration = audio.duration;
                    if (seek && isFinite(duration) && duration > 0) {
                        seek.value = (audio.currentTime / duration) * 100;
                    }
                    if (elCurrent) {
                        elCurrent.textContent = formatTime(audio.currentTime);
                    }
                });

                audio.addEventListener("loadedmetadata", function () {
                    if (current !== audio) {
                        return;
                    }
                    if (elDuration) {
                        elDuration.textContent = formatTime(audio.duration);
                    }
                });
            });

            if (btnPlay) {
                btnPlay.addEventListener("click", function () {
                    if (!current) {
                        startTrack(0);
                        return;
                    }
                    if (current.paused) {
                        current.play();
                    } else {
                        current.pause();
                    }
                });
            }

            if (btnPrev) {
                btnPrev.addEventListener("click", function () {
                    var index = (currentIndex <= 0) ? audios.length - 1 : currentIndex - 1;
                    startTrack(index);
                });
            }

            if (btnNext) {
                btnNext.addEventListener("click", function () {
                    var index = (currentIndex < 0) ? 0 : (currentIndex + 1) % audios.length;
                    startTrack(index);
                });
            }

            if (seek) {
                seek.addEventListener("input", function () {
                    seeking = true;
                    if (current && isFinite(current.duration) && current.duration > 0) {
                        current.currentTime = (seek.value / 100) * current.duration;
                        if (elCurrent) {
                            elCurrent.textContent = formatTime(current.currentTime);
                        }
                    }
                });

                seek.addEventListener("change", function () {
                    seeking = false;
                });
            }

            function applyVolume() {
                var value = volume ? (volume.value / 100) : 0.8;
                audios.forEach(function (audio) {
                    audio.volume = value;
                });
            }

            if (volume) {
                volume.addEventListener("input", applyVolume);
                applyVolume();
            }

            if (btnMute) {
                btnMute.addEventListener("click", function () {
                    var muted = !btnMute.classList.contains("is-muted");
                    audios.forEach(function (audio) {
                        audio.muted = muted;
                    });
                    btnMute.classList.toggle("is-muted", muted);
                    btnMute.setAttribute("aria-pressed", muted ? "true" : "false");
                    btnMute.setAttribute("aria-label", muted ? "Activar sonido" : "Silenciar");
                });
            }
        }());
    </script>

</asp:Content>
