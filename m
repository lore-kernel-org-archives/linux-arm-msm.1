Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635937;
	b=iUfw19bGXoaKOVDwjZDy6W3nQTHfcwMDT7upBcN6PdNSlCNr5OboeARIkoWTgt5+ijtg
	 W1jO1Gps/DMWGzSpzjCXzR4Z54ihtVd3PBv8gieDC38Melj/H4bXk9EaxfvJyO4gw5Ns+
	 L5Xf6iz4Vz62MgmeyuCC3T4cMN8kp/ABuDd+1WncmKTrz5tVh2XcSWPouyWoF2UlkFCyA
	 zsFS9q6zxso6SMl4yo/WvzeHc0i+r/7mykn47ZkLeHd4ZAqNc+7DmtNdhrSx9IJqP8y2g
	 5BqJCI9UkXNq/qzFJUWVQ5bE91VH6jcKgpDVhKKinzWrj2iIWL8J/j4AxctrF2iyIqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635937;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mfFQNgf//tyXldNIoqhNTzjx1Rav7BriuB98B/brkfM=;
	b=S+S4fRgcNW8ehlCehqQMq0uOAxNOCgenl4DJTLcT+nSGLbdEq8pM9diuwZyMvjq71927
	 0HCicVSoXH5u6+IcFjhA3/yC1BmpiQ3OswtYgaJuxOL2CREo2n+JyrZgXoFp2wJgk4gD5
	 nyVAzpiPGzFu9GDJ+bWjXBlIetNRpEZOSLIXPQ5Pl4cwFqT31AYqE7E9cs/dwT93CJAWK
	 NDplCk7rkjhA6+NMCawoN2dGuIIDV1gy+P1dzsDpKpfjX7YreVHYBCJNiJh0iGvNYj8H9
	 8ehp+IDatC+8naaJniqSoSb/jcW9DoZ/eWroz/Qzy58Evm0GwD8c8RIp3amTDEt2atQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKmy0hiv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D68A606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 13:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKmy0hiv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2807D1F000D9;
	Wed, 30 Dec 2026 13:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635937;
	bh=mfFQNgf//tyXldNIoqhNTzjx1Rav7BriuB98B/brkfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZKmy0hivGCTRFUKJWEF7VToHKqJWXSCML7OEQugsIN1J1ZvsVgdBwGP0S1N1M9QDs
	 P0RshmsnEQR9A2q2OX+rRTUt+WYfclCnyfdxb5Zc6ySBvzSe07ADdt4IpAg7GS+TmH
	 yYmSTy+a2aGKfyApGtZsNSIwYCDF7HYgKp9+mw3vKO7WnyXTbLhBpbK17En1t1kPrS
	 i7X/X5GUbCfJR8n2JgqlcMnJlnnUmkJjKYbTwg8hTstTe9UdMti04qAat113I58T5p
	 mImPUUBIequiTZt6ggVFB94MA5M8fC/w41rma3aCzTdUFHloCDeNMADOpZUHzE1axI
	 GXCvhEIkoSnww==
Message-ID: <sashiko-outbox-292840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] soc: qcom: qmi_encdec: bound decoder reads by the
 remaining input
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amit Bashan" <bsnmyt594@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261230125328.142311-1-bsnmyt594@gmail.com>
References: <20261230125328.142311-1-bsnmyt594@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 13:05:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: qcom: qmi_decode() rejects valid messages on undersized
  driver buffers
--

commit 855fa28a9fb840d98f475a9443368dd4b4a1bcd0
Author: Amit Bashan <bsnmyt594@gmail.com>

soc: qcom: qmi_encdec: bound decoder reads by the remaining input

This commit adds remaining-input bounds checks to the QMI decoder for
TLV headers, basic elements, strings, and structs, and rejects buffers
shorter than struct qmi_header in qmi_decode_message().

> diff --git a/drivers/soc/qcom/qmi_encdec.c b/drivers/soc/qcom/qmi_encdec.c
> index 28ce6f130b6ac..a605face83a5b 100644
> --- a/drivers/soc/qcom/qmi_encdec.c
> +++ b/drivers/soc/qcom/qmi_encdec.c
[ ... ]
> @@ -726,6 +740,17 @@ static int qmi_decode(const struct qmi_elem_info *ei=
_array, void *out_c_struct,
>  			return decoded_bytes;
> =20
>  		if (dec_level =3D=3D 1) {
> +			/*
> +			 * The loop test promises one byte, a TLV header
> +			 * is three.
> +			 */
> +			if (in_buf_len - decoded_bytes <
> +			    TLV_TYPE_SIZE + TLV_LEN_SIZE) {
> +				pr_err_ratelimited("%s: TLV header, %u byte(s) of input left\n",
> +						   __func__,
> +						   in_buf_len - decoded_bytes);
> +				return -EFAULT;
> +			}
>  			tlv_pointer =3D buf_src;
>  			QMI_ENCDEC_DECODE_TLV(&tlv_type,
>  					      &tlv_len, tlv_pointer);
[ ... ]
> @@ -788,6 +822,20 @@ static int qmi_decode(const struct qmi_elem_info *ei=
_array, void *out_c_struct,
>  			return -ETOOSMALL;
>  		}
> =20
> +		/*
> +		 * A struct or a string is decoded out of the tlv_len bytes at
> +		 * buf_src. At the top level that is the length from the TLV
> +		 * header, which nothing has compared with the input yet.
> +		 */
> +		if ((temp_ei->data_type =3D=3D QMI_STRUCT ||
> +		     temp_ei->data_type =3D=3D QMI_STRING) &&
> +		    tlv_len > in_buf_len - decoded_bytes) {
> +			pr_err_ratelimited("%s: element 0x%x of %u byte(s), %u byte(s) of inp=
ut left\n",
> +					   __func__, temp_ei->tlv_type, tlv_len,
> +					   in_buf_len - decoded_bytes);
> +			return -EFAULT;
> +		}
> +

[Severity: Medium]
Does applying this change on the current tree break valid QMI message
handling in drivers with undersized receive buffers?

With these checks, qmi_decode() returns -EFAULT on truncated messages
and qmi_invoke_handler() drops them instead of calling the handler.  On
this baseline, ipa_qmi_setup() allocates only 20 bytes for 27-byte
IPA_QMI_INDICATION_REGISTER requests, breaking IPA QMI handshakes.

Similarly, qcom_pdm_start() allocates 81 bytes for up to 333-byte
SERVREG_LOC_PFR_REQ crash reports, dropping crash reports if this lands
before the buffer-enlargement patches.

The commit also carries Cc: stable@vger.kernel.org while the required
IPA prerequisite patch in the net tree is not marked for stable.  In
addition, qmi_sample_probe() in samples/qmi/qmi_sample_client.c still
allocates 7 bytes less than the longest test_data_resp_msg_v01 response.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230125328.1423=
11-1-bsnmyt594@gmail.com?part=3D1
