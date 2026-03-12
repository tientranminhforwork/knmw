document.querySelector('#feed-pic-upload').addEventListener('change', () => {
    document.querySelector('#postImg').src = URL.createObjectURL(document.querySelector('#feed-pic-upload').files[0])
});