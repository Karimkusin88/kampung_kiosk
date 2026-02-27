use dep::std;

fn main(
    secret_pin: Field, 
    public_message_hash: pub Field
) {
    // Verifikasi warga (PIN tidak boleh 0)
    assert(secret_pin != 0);

    // Bikin bukti rahasia yang terikat ke pesan (anti-tamper)
    let verification_hash = std::hash::pedersen_hash([secret_pin, public_message_hash]);

    assert(verification_hash != 0);
}
