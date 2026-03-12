var swiper = new Swiper(".mySwiper", {
    direction: "vertical",
    slidesPerView: 5,

    pagination: {
        el: ".swiper-pagination",
        clickable: true,
    }
});

var swiper = new Swiper(".mySwiper2", {
    direction: "vertical",
    slidesPerView: 3,

    pagination: {
        el: ".swiper-pagination",
        clickable: true,
    }
});


document.querySelectorAll('#follow-btn a').forEach(follow => {
    follow.addEventListener('click', () => {
        follow.classList.toggle('liked3');
        const userId = follow.closest('.btn').getAttribute('id')
        if (follow.classList.contains('liked3')) {

            fetch('/knmw/unAddFollow?userId=' + userId, {
            })
            var likedByElements = document.querySelectorAll('#follow-btn a');
            likedByElements.forEach(likedByElement => {

                likedByElement.textContent = 'Follow';
            })

        } else {

            fetch('/knmw/addFollow?userId=' + userId, {

            })
            var likedByElements = document.querySelectorAll('#follow-btn a');
            likedByElements.forEach(likedByElement => {

                likedByElement.textContent = 'Followed';
            })
        }
    })
});

//window.addEventListener('scroll',()=>{
//    document.querySelector('.profile-popup').style.display='none'
//})   

//profile
document.querySelectorAll('#my-profile-picture').forEach(AllProfile => {
    AllProfile.addEventListener('click', () => {
        document.querySelector('.profile-popup').style.display = 'flex'
    })
});

document.querySelectorAll('.close').forEach(AllCloser => {
    AllCloser.addEventListener('click', () => {
        document.querySelector('.profile-popup').style.display = 'none'
    })
});

document.querySelectorAll('.close').forEach(AllCloser => {
    AllCloser.addEventListener('click', () => {
        document.querySelectorAll('.profile-popup-2').forEach(All => {
            All.style.display = 'none'
        })
    })
});
document.querySelectorAll('.profile-photo-2').forEach(AllProfile => {
    const userId = AllProfile.closest('.profile-photo-2').getAttribute('id')
    AllProfile.addEventListener('click', () => {
        document.querySelector('.profile-popup-2#a' + userId).style.display = 'flex'
    })
});

document.querySelectorAll('.close').forEach(AllCloser => {
    AllCloser.addEventListener('click', () => {
        document.querySelectorAll('.profile-popup-3').forEach(All => {
            All.style.display = 'none'
        })
    })
});
document.querySelectorAll('.profile-photo-3').forEach(AllProfile => {
    const userId = AllProfile.closest('.profile-photo-3').getAttribute('id')
    AllProfile.addEventListener('click', () => {
        document.querySelector('.profile-popup-3#a' + userId).style.display = 'flex'
    })
});



document.querySelector('#profile-upload').addEventListener('change', () => {
    document.querySelectorAll('#my-profile-picture img').forEach(AllMyProfileImg => {
        AllMyProfileImg.src = URL.createObjectURL(document.querySelector('#profile-upload').files[0])
    })
});



//post
document.querySelectorAll('#create-post').forEach(AllProfile => {
    AllProfile.addEventListener('click', () => {
        document.querySelector('.add-post-popup').style.display = 'flex'
    })
});

document.querySelectorAll('#create-post-2').forEach(AllProfile => {
    AllProfile.addEventListener('click', () => {
        document.querySelector('.add-post-popup-2').style.display = 'flex'
    })
});
document.querySelectorAll('.close').forEach(AllCloser => {
    AllCloser.addEventListener('click', () => {
        document.querySelector('.add-post-popup').style.display = 'none'
    })
});



document.querySelector('#feed-pic-upload').addEventListener('change', () => {
    document.querySelector('#postImg').src = URL.createObjectURL(document.querySelector('#feed-pic-upload').files[0])
});

document.querySelectorAll('.close').forEach(AllCloser => {
    AllCloser.addEventListener('click', () => {
        document.querySelector('.add-post-popup').style.display = 'none'
    })
});

//icon
document.querySelectorAll('.liked-by-by').forEach(liked => {
    liked.addEventListener('click', () => {
        const postId = liked.closest('.liked-by-by').getAttribute('id')

//        fetch('/Project/get-liked?postId=' + postId, {
//
//        })
        document.querySelector('.like-popup#a' + postId).style.display = 'flex'

    })

});

document.querySelectorAll('.close').forEach(AllCloser => {
    AllCloser.addEventListener('click', () => {
        document.querySelectorAll('.like-popup').forEach(All => {
            All.style.display = 'none'
        })
    })
});


document.querySelectorAll('.interaction-buttons span:first-child i').forEach(liked => {
    liked.addEventListener('click', () => {
        
        liked.classList.toggle('liked');
        const postId = liked.closest('.interaction-buttons').getAttribute('id')
        if (liked.classList.contains('liked')) {
            var likedByElements = document.querySelectorAll('#liked-by-' + postId + ' p b');
            likedByElements.forEach(likedByElement => {
                let currentLikes = parseInt(likedByElement.textContent);
                likedByElement.textContent = currentLikes + 1;
            })
//            var xhr = new XMLHttpRequest();
//            xhr.open('GET', '/Project/addLike?postId=' + postId, true);
//            xhr.send();
            
            fetch('/knmw/addLike?postId=' + postId, {

            })

        } else {
            var likedByElements = document.querySelectorAll('#liked-by-' + postId + ' p b');
            likedByElements.forEach(likedByElement => {
                let currentLikes = parseInt(likedByElement.textContent);
                likedByElement.textContent = currentLikes - 1;
            })
            fetch('/knmw/unAddLike?postId=' + postId, {

            })
//            var xhr = new XMLHttpRequest();
//            xhr.open('GET', '/Project/unAddLike?postId=' + postId, true);
//            xhr.send();
        }
    })
});



document.querySelectorAll('.bookmark span i').forEach(liked2 => {
    liked2.addEventListener('click', () => {
        liked2.classList.toggle('liked2');
        const postId = liked2.closest('.bookmark').getAttribute('id')
        if (liked2.classList.contains('liked2')) {

            fetch('/knmw/addBookmark?postId=' + postId, {

            })

        } else {

            fetch('/knmw/unAddBookmark?postId=' + postId, {

            })
        }
    })
});
//profile-sub
document.querySelectorAll('#my-profile-picture').forEach(AllProfile => {
    const userId = AllProfile.closest('.search-name-result').getAttribute('id')
    AllProfile.addEventListener('click', () => {
        document.querySelector('.profile-popup#a' + userId).style.display = 'flex'
    })
});

document.querySelectorAll('.close').forEach(AllCloser => {
    AllCloser.addEventListener('click', () => {
        document.querySelectorAll('.profile-popup').forEach(All => {
            All.style.display = 'none'
        })
    })
});
