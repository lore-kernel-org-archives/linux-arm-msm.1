Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821703;
	b=sDqe45h1kLMGfh5s79RYkF2/X3CyVJ9NQTstx04HWU1we0lh4LpyIvMC7B3ztzrbnoyX
	 JeKZjuI7Eu8G2BPughgTwuRjXUpJZ6FdGXeE/+PuzPSBplADfyIHg0DZh7tWesGEgEyxf
	 uWVBPnFw116qNr1dA0S4TnJ2l8qxp4A/8mI9jD7ltjCcNz5J3DHgXvHZ2l4buGMU2/xr5
	 xAsN7kJp9KHNv+hdCGpJQRKv2qdneIWijY+BG80qSBxfCxH8DzOw5ckzpyz8QGf3FZgnw
	 mUumH72fXH2Dcuk1g7JpRm2d8iFRWulz+pO4AHSwpfoMqo0oJdUqGM92TrC0HSIpReg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
	b=v7ndGlbcHZ9RktEMjf/g/ZepmgfIVMqkLelx7d7+QB+E1e9N0qj+GN/jdy5E+3k+3+dB
	 OKLGJGgX5XXqFjT/rshfRyAuF6qsqi00waZeCkn1XV5rdnfYGS8r6YSZAU7/OBvbuGUCX
	 /tClDMQQwB8WpgIwVugdLCOqYHaJTrfzLyt1iPBYFOJYhAvil+Ssp7e8MmbZeBpF1JxRl
	 RV9+7NAleIq/2jDBnA0N+JZ+rmDClY+h4mYJsdJI+4ZNoXt4idMX5NWgOrPhkhtKi3C4T
	 ILcHwIO1mzRnE6VG1qIkUYE3n+nVEPjT9cJhNIlTpX8Sb1plPQWhUQK0zT22wajay8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7jmOEgS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XHX3yhOM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C12606A334
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C12606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7jmOEgS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XHX3yhOM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATB9N010225
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 13:08:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=; b=F7jmOEgSzcu1c9Yr
	6dZIuUCuFPejV+0pv9G0dhFYKGFYFknPH67BlRbuEEv28rXohVHsna2/ZKCY1hlR
	q1ejdrCuqVi0mmYqfn9emE94koP6PWok6YolBahoZ76/L7Lqhg/jjSXg/rPn1MSd
	4RyiFQ8VJyIYlYhydaYPDGQtm3WESuqdS+wKmZaXLjUab3E9RsA5T9Qamh3qsjLw
	8oe5ijOaqK3+i1xff7JO39suKFueVF9QbDNO4ghO62vFFP56dFVFQ/BtdHQaK7tV
	/+Jh49IfKdk/stksy2bjwbH4EIGaAb0gmhmIUkF4HKtoRb2KquGEBa9uHf0KSCg6
	LwpBWg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5918j9b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 13:08:22 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210bbc04abso16774276d6.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:08:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821701; cv=none;
        d=google.com; s=arc-20260327;
        b=FSA3x6CSRyG+MEtnkgc4w8aDVfoMV/b2HiJi3W9ErcFYJi8UC8T4+56856WjdqR7+C
         ezrBns8dYSgIPgDUIUPkAisyNpFP1PwpTL98ArB3mpnhKZdSTNemgSVBcHvnQqJyakUQ
         78M0Mr9D1YxHMu7c2eiAlZxwlERthcPegSD1Hw87PlKVr2/kjWedZgMF+M5RdxPE8vC3
         2gruEQkdBdnbB+dkYz1CT85dDAyoocVoGWaNemOsl2ZTHU2/JxwVrrMT+BpLWWm/WyAO
         vPQAgVG3lx6UpBcblnRvLvTCW1o7f6sTyRUfPA1Cmn5Eq7h1ZW9FAJriWgvz+KggavDe
         8hKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
        fh=RbXYxZ2BXl3AzR/5dnJO/zo+FJgZi3fzFLeMEWWKyWU=;
        b=NF8zd9vHZE8JYGwN6awdSVNy6pbY4dedEvTOtEF4q0W7vHdoopFnN7epUcSEn5QCmP
         IwiuulemR69pUoxPoka5Nbm4eAIWm3mcJEpDL+szLpyg9cbTd1K4sw/VEOY4oXnW1FcI
         jMu5F++AMsur9Ga74S4GMgZJZBS+W6JnTJs3Ihpm4HkNN89pqyI+hrb+pJSw1oqfQZk0
         h3HozKZKgS/e4qZx6m4YYK8M2/cRGOgLfoC2uwRYrvowaoGqo6Yeh02/xCLLvJkFaerJ
         vZ2wLqi7Xv7FDJeGGysU8HkfNRWTK5AOztBBLFANO2XhjYJ0aVc+w/Rbtn3d1z+9hnYI
         K/lw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821701; x=1797426501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
        b=XHX3yhOM/SZjj867aUM1rLHaQkdbFwrk58pQ+claWTH5ePlklRz02BgjFIxtz8iDzx
         kaqqdqVS7BT3CCKP0iV1FsHimS+IImos+RspaTai3Rq04gdkYDSzwQquy0Fa1FRYUsfa
         EZTyHAWqg5bST9yCwf98mqLkh3rT2Q4Gsy0XyUWGlnYCZ+2DlJwTKqTYYsd87uP5Wb4j
         qdqYGoGhJxFZQhIrcWYGV2KpBGHLW7cj4DiJW6f1g7f8ODWAXypmB3XdqCNtsUrt7BFq
         ehqzXnlA67+nGfdvjiw6MRzD5txTXioPwLrLAQDgW8Zbn2v7wSBh3bQliR7BbkxUbEjs
         4SPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821701; x=1797426501;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
        b=BhimddqGxzPbXzKKBcph33CSWZ8x7lV0yQHIavEC41WGXLH8UZiVTjLfq0eGEOkylk
         7AQ4OdJclEehK5t2NBdC0mxb9iAs3HOaLY/JExkTMnaelS9XFZvRif81YyTnuT93p60B
         BNfFiSrGB3RJ4ngerCcjx/X26c+7R7Ig0B0FqlchjFMtbG+Ew7WIzFNxZ02ExUfwqsHV
         4oiMt7Xj/rrA3b1SK6DXT+1kngc8gGFZU+5OyX0GSIvb+tEYqD9qBe8aAq04hO/hniB0
         iR4C/LuCPW6Y4JDk3qAHZfYJaAhBQ+3AtG/wsnnHf1BhcKIDvqwU1PbNDGsWEKNP6W75
         WATA==
X-Forwarded-Encrypted: i=1; AL+hErGwmAGF7+zPtTftMuUpgmvp1K/0Z0tILkvmncsEAXH4N3i2APLvgPlEnwqjKMzuvHZf5TDF6+ZJuT4bGM9T@vger.kernel.org
X-Gm-Message-State: AB4q+uHWJEKgpV0OTI8iY+1NUlMwPCVLxa/QRLVrMh+Xfvhxlu6afJor
	SC2IK0BejEAt9PRn8vlzxQtr1MTajo0+7kRZcKaCOR6bc5ucElsgk8/Gpturctucb/QTWEzniTB
	ywcX+FXx63l+JSLbgyArN6gVKW+nTjnHjyj4HchLJ/0nsHsiFeKOi3YsvbzCEYyVRqeIaY3HIiV
	W84BmRykAulo9mKyeuv5SH+4YzQdTjYuIwJ2Eajh/WHBw=
X-Gm-Gg: AZFdTZddUz0bDNCABgsfg+BVUt1qBhwsTZ/lyANxBMX5aYe1ANxn4heCPo5RpA6GnoE
	EoXH7wV9680UlyAygiQC321LnuQZV9rNyGFoyRaqGU5xRaL20L96c5F3aLRbVk+8N7Ko6m210lm
	kqmud4m+C/0IT6rnOTAs0xOT+q3+1CJ27J4nA/+In3vL9Wok5uTRZi1/ET4lmxJoFbU25MbFakg
	oMsjfO4fp5Y+WZRTy2h0Nmbnkut5vW5WQtkmcOO5EaBRd0YcLppBTIarfAY4qC7ztD6injj5XKh
X-Received: by 2002:a05:6214:400c:b0:91c:74ce:a452 with SMTP id 6a1803df08f44-923c37116d9mr35301886d6.46.1796821701106;
        Wed, 09 Dec 2026 05:08:21 -0800 (PST)
X-Received: by 2002:a05:6214:400c:b0:91c:74ce:a452 with SMTP id
 6a1803df08f44-923c37116d9mr35301106d6.46.1796821700466; Wed, 09 Dec 2026
 05:08:20 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796814618.git.zwq2226404116@163.com> <94f44f8e72db6dd8dd9167e2aecd8309706e1ecc.1796814618.git.zwq2226404116@163.com>
In-Reply-To: <94f44f8e72db6dd8dd9167e2aecd8309706e1ecc.1796814618.git.zwq2226404116@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:08:05 +0100
X-Gm-Features: Aa3M54rmb1iS1rconvUj_s8fI3bhsi9n6OnLxMGskSQJZ5euc9BNyBbB7mS1Cb8
Message-ID: <CAFEp6-0+UXCpzEirgRRVod_W8dn2RsEC79Wb9kNvebTLWRvyiw@mail.gmail.com>
Subject: Re: [PATCH v8 1/2] bus: mhi: pci_generic: add Rolling Wireless
 RW135R-GL and RW151 support
To: Wanquan Zhong <zwq2226404116@163.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: KMOyh_Ol4yWQTp05UzQdH5qUwEsru6Ue
X-Proofpoint-ORIG-GUID: KMOyh_Ol4yWQTp05UzQdH5qUwEsru6Ue
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b1952c6 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=Byx-y9mGAAAA:8 a=XrlltpYZvoYI4AURJBsA:9
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfXymlnYeJT157s
 WUlzoKS7oGunQtO4lm3P7jAbiIjNStAWQCwnr8tV5wSAsR1Edmgl5MrSiyTqVOVodvtHCMsF3sG
 TFAYdvWuKqYRM788YDf71J/yA5WvxxQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX7uW8FeGj+feA
 Ru/l9nijwcs8lwlU0cEGt/uhNIsF4pnSTJfncGvF/I9Y2IKYntSv2bqHW1ROrvxhOawdWYtxWAd
 VOb+dY2y5UmEHoa5HjQ+rJZbzoPm+KRFpmVr4GaHZb1ywYqr7orORGRAaohonrlKHwNCommh6cf
 9xKfd+mWVhZ11RZYmw2i38vO3sjo5Ev9VcFuUXKcq9QJsqgqYzH/SyOmeH/LhW1igghVOiWO2jJ
 ktd3KO6cO5EZ45UejtxvysBgW/R8hwVW9HIUF58lhbB+sg7pkmp/QadnGV3difduwN3LwjNFMIs
 fV7fUh3sNhfV5/yDHMlzjKiDn+84vDHZlBjcZvwa+/2bJzUsbxZ9qSLdQHQUdc4W8gZqbAmqSCN
 W4ZAgbwYhCsj0KpAeSwxx6szG4VRwAhkNS/9hF1U+fDOls5LLL8VSV2YNJi0uRd3RadllpdpwhM
 kM0xhW8sKLDkNI0FhGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090049

On Wed, Dec 9, 2026 at 12:15=E2=80=AFPM Wanquan Zhong <zwq2226404116@163.co=
m> wrote:
>
> Add MHI PCIe device configuration for Rolling Wireless modules:
>
> - RW135R-GL (Qualcomm sdx35): SAHARA, DIAG, MBIM, DUN, FIREHOSE, ADB,
>   NMEA and IP_HW0
> - RW151 (Qualcomm sdx75): MBIM-based config for most SKUs
> - RW151 SP (2099:1502): QMI on channels 14/15 instead of MBIM
>
> Share one channel and event table for RW135R-GL and RW151 MBIM SKUs.
> Keep a separate channel and event config for the SP variant so future
> SP-only tuning does not affect other Rolling modules.
>
> Register PCI_DEVICE_SUB entries on QCOM 0x011a (sdx35) and 0x0309 (sdx75)=
:
> Rolling sub-vendor 0x2099 with PCI_ANY_ID sub-device where MHI layout is
> shared; explicit 1502 before the wildcard; HP OEM via PCI_VENDOR_ID_HP
> and PCI_ANY_ID.
>
> Add PCI_VENDOR_ID_ROLLING_WIRELESS to pci_ids.h for the official PCI
> subsystem vendor ID; pci_generic uses numeric 0x2099 in the ID table.
>
> Use Rolling-specific EDL firmware paths under qcom/sdx35/rolling/ and
> qcom/sdx75/rolling/.
>
> Tested-on: Rolling RW135R-GL hardware (MHI probe, MBIM, DIAG, ADB,
> suspend-to-RAM)
> Tested-on: Rolling RW151 hardware (MHI probe, MBIM, DIAG, ADB,
> suspend-to-RAM)
>
> Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> ---
>  drivers/bus/mhi/host/pci_generic.c | 127 +++++++++++++++++++++++++++++
>  include/linux/pci_ids.h            |   2 +
>  2 files changed, 129 insertions(+)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index b636e2c23b4d..7444b314d635 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -948,6 +948,121 @@ static const struct mhi_pci_dev_info mhi_netprisma_=
fcun69_info =3D {
>         .sideband_wake =3D true,
>  };
>
> +static const struct mhi_channel_config mhi_rolling_generic_channels[] =
=3D {
> +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_UL(12, "MBIM", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(13, "MBIM", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> +};
> +
> +static struct mhi_event_config mhi_rolling_generic_events[] =3D {
> +       MHI_EVENT_CONFIG_CTRL(0, 128),
> +       MHI_EVENT_CONFIG_DATA(1, 128),
> +       MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};
> +
> +static const struct mhi_controller_config modem_rolling_rw135r_config =
=3D {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_generic_channels),
> +       .ch_cfg =3D mhi_rolling_generic_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_generic_events),
> +       .event_cfg =3D mhi_rolling_generic_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw135r_info =3D {
> +       .name =3D "rolling-rw135r",
> +       .edl =3D "qcom/sdx35/rolling/prog_firehose_ddr.elf",
> +       .config =3D &modem_rolling_rw135r_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
> +static const struct mhi_controller_config modem_rolling_rw151_config =3D=
 {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_generic_channels),
> +       .ch_cfg =3D mhi_rolling_generic_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_generic_events),
> +       .event_cfg =3D mhi_rolling_generic_events,
> +};

It doesn't look different from modem_rolling_rw135r_config.

> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_info =3D {
> +       .name =3D "rolling-rw151",
> +       .edl =3D "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +       .config =3D &modem_rolling_rw151_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
> +static const struct mhi_channel_config mhi_rolling_rw151_sp_channels[] =
=3D {
> +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_UL(14, "QMI", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(15, "QMI", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> +};
> +
> +/* SP (2099:1502): same as generic today; kept separate so SP-only tunin=
g
> + * does not affect MBIM SKUs sharing mhi_rolling_generic_events.
> + */
> +static struct mhi_event_config mhi_rolling_rw151_sp_events[] =3D {
> +       MHI_EVENT_CONFIG_CTRL(0, 128),
> +       MHI_EVENT_CONFIG_DATA(1, 128),
> +       MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};

It doesn't look different from mhi_rolling_generic_events.

> +
> +static const struct mhi_controller_config modem_rolling_rw151_sp_config =
=3D {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_rw151_sp_channels),
> +       .ch_cfg =3D mhi_rolling_rw151_sp_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_rw151_sp_events),
> +       .event_cfg =3D mhi_rolling_rw151_sp_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_sp_info =3D {
> +       .name =3D "rolling-rw151",
> +       .edl =3D "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +       .config =3D &modem_rolling_rw151_sp_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
>  /* Keep the list sorted based on the PID. New VID should be added as the=
 last entry */
>  static const struct pci_device_id mhi_pci_id_table[] =3D {
>         {PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0116),
> @@ -961,6 +1076,9 @@ static const struct pci_device_id mhi_pci_id_table[]=
 =3D {
>         /* Telit FE912C04 (sdx35) */
>         { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x1c5d, 0x2045),
>                 .driver_data =3D (kernel_ulong_t) &mhi_telit_fe912c04_inf=
o },
> +       /* Rolling RW135R-GL (sdx35) */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x2099, PCI_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw135r_inf=
o },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
>                 .driver_data =3D (kernel_ulong_t) &mhi_qcom_sdx35_info },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
> @@ -995,6 +1113,15 @@ static const struct pci_device_id mhi_pci_id_table[=
] =3D {
>         /* Telit FE990B40 (sdx72) */
>         { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x1c5d, 0x2025),
>                 .driver_data =3D (kernel_ulong_t) &mhi_telit_fe990b40_inf=
o },
> +       /* Rolling RW151 (sdx75), SP variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x2099, 0x1502),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_sp_i=
nfo },
> +       /* Rolling RW151 (sdx75), Generic variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x2099, PCI_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
> +       /* Rolling RW151 (sdx75), HP variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_HP, PC=
I_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0309),
>                 .driver_data =3D (kernel_ulong_t) &mhi_qcom_sdx75_info },
>         /* QDU100, x100-DU */
> diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
> index 63774ae2bf71..e4c5eb9fa3a1 100644
> --- a/include/linux/pci_ids.h
> +++ b/include/linux/pci_ids.h
> @@ -2644,6 +2644,8 @@
>  #define PCI_DEVICE_ID_SPACEMIT_K1      0x0001
>  #define PCI_DEVICE_ID_SPACEMIT_K3      0x0002
>
> +#define PCI_VENDOR_ID_ROLLING_WIRELESS 0x2099

You add it but you do not use it.

> +
>  #define PCI_VENDOR_ID_PICOHEART                0x20fa
>
>  #define PCI_VENDOR_ID_HINT             0x3388
> --
> 2.53.0
>

Regards,
Loic
