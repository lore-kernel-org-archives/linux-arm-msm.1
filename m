Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208411;
	b=V0j5JJ9LrZ3vJzOCHEnuI5150QcZ2zS7Nq71bL6tz+BaIg36nM5MwMzVkF+ueR0Gx6Sz
	 2M2nbLOb87WOXECC9XTMPtGiPclxLPhfmH6vFkx9lODy0x/Cn52We7qgawLCNBqfN1gTx
	 vKbqqnIDQp/YjTuXQ9ovKZZab9HF/3b1zF/mSTT6FvKyQYkn/QV3D12YbwV3Ozy/d0bex
	 svc91ldjvUIl1n2fm+Wjg12X5lRd36C7TKIg8xSIsRopO8UxUq7/yX+BajZ+yxqXgDvqx
	 xZS14DrKxp3eH2fVnka1relQfTgy01yR2B9Xi+wWfN+tLJN7oRKCGkE6xHAM/99f1gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208411;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
	b=C1Vl0QTf442hYGn7EujqpSrx4+WazdrBFfFXl4rQM0G+nt1p+BnsiGwJlmXPFovS3tFm
	 Chewb711gJQP0I8cCoiOvyPzor1FJEw0RjqXqEIoNkUwvFHvlJ0gLHLHRz5twARBlQptJ
	 L3q/RPZsZ5TTG1z63lioyr7LhWWFZcMyXTzlEnhJ9ubmUm1eO2N5iox8tbZQRtwwgPmnE
	 /UKrdgmJcOOuqMFcdzzvqRzZhWxI09DEypHns4aJZ+nvQKBkmiUoxvbpi60CX0cx9+lBx
	 HcqyYEH8kwrLkktL9XPdM52pwqJvmv+wDProTJhYOAT08BLksPlyI/zYLO+5SlEhF0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsgQ4lkg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BN/rUIZr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA238606A339
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA238606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsgQ4lkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BN/rUIZr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJip672446
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:46:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=; b=OsgQ4lkgu3JqderD
	hvsmiT4u9e7OLNkZHrv24HsgFhFrt+mXDO5fRD3wN0tyA+0qkFjjyUo3tL7bGds2
	5nPb4fUbaMZOF+B0jbbDwizyL9V7PJM8bMGyg3yz2QIs7Pxz9KJPbBghPMUNKq4k
	JKAK/M5Z7mCtsdsPDgrPyqRIi9ISn4JEWGQHMF8ZvCUTiGgWRLdWdd+sd/3cscjs
	6rsU9q6cVHRbdsT0tRBF5jkN/+RNkpRaseqgy35/XfQ1yQZrlVezqjCjETwXCnh5
	bPO+za2HvVMdBByAxbOtwE8QrTv/uY5+Vmfeql1eC5ctY3RLqq5IZ1dZGAAMqw/v
	k5SH6g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm35p9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:46:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a37bdbae0so550175585a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:46:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796208407; cv=none;
        d=google.com; s=arc-20260327;
        b=hvL11hWkUk94GWqL6y0K2MnyeBnlChqlvR7v3an9aoiJwsK78y+JpV3f6k/TN/ojPp
         l+ofBjhVFuIoGPYCvV1W3AcFDZbVVMC5e3s+J6SrRxyyZ4CeILkAomJsmE/M2N+oSKAR
         ofX71egqf6OrhWgvY6B96jwJBejtBqt73yMB+LiSReX02GDvJEuJwy2dXa23ZdMEHSN/
         DYFbzK23X+8SJLXDDvG7zw98eYvx+rMQ0Ozc3vukSpv43ooGe2fhq2F+2aJNT7jORl71
         Ud4vk85AMsxbKGot394tI467DC5SPh6WzINhWEo71RFBLAqzxFWKsuWcf7DDuUbic5kf
         Z1zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        fh=YVpDKNAdv2PdSV0l8QW0XoFMbz4XUrIt86jaHpwQnmg=;
        b=DsCkLM1vkWje8mI7LiXqld4ODLy75RmbfqS4lFfg/glUR4iO2lsGBkoZD2LOp6Wp7m
         BV93p21BGTDrJnicLLXj9Ok+YKRKsbwrHKpjwCwxQkTwBNZbmWCOYFa1YFXqJTuZCMXl
         3xkVmv6Kng/ldG3KcrPSnWHekOgtonIucBvS38KXZrWwAgvE8KC2fusQsG6mCDCmyMGT
         pCH8D8jqFfgKptufKObdgOU2HvaiDAzJJwDXkFGJpF8YTaia1DXBBuHOxF2uc13pozNu
         mK8y5we8ZGphzZ9Z64r62y/TLRbnRCrD31GK7LPAXDCTjQrxpJg88G1nGSwtLdxB5gve
         maFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208407; x=1796813207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        b=BN/rUIZrbCTX6qmYLS9UfrnPtacyL3NprRL6QYLEYwoXQwlOor1HaM4YQMfEq+3Wdr
         IJ1LeCY/RqdfS7pIXK1pPLSFSd7j5LRxtuTdZ+dOpOg+/v6dIhQ1j9yrg5RGsJjlsdxb
         v8TBNN8LelBGzM2YKNkJ35fKPdcZ7Q84I21kiKqNlcTVBBDE2rkAj0JyT8m1EcIZwnlE
         RWWiRX/wvIF/zAxQSn+6lt1SYefhq7OMDjt/2sQHKACWyuCuSNBSVpCV39V0OayfsqOn
         DfIL4btqLE24aYfVl8aG84PW1PnCCZN9nYzCI3T9NJL+kpECrCQeBaIoX5hxR+Yz+3Z9
         sncA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208407; x=1796813207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        b=u1cL/DKD8sJz4Gz9M7oNtio69e2nlIdKiCDy8zNHdFVbd5PeI0pmTmBMRcbcCJY6Bk
         b3EscaF9HYOfKA88ahI3C36Ilqrvj6ZMwlIdPzDoBfNi4Um9KuLNrjNqJTm7thZXdqME
         F7zXXJtE/JJ8kvUcIjaTa/ATRCir9qddpvWCC0+XRnEQRxcwdei+JDVPnvD/Gk/MSdE3
         79AygEw59mK23Ww2t2dJAMAFay+2bbO16akKdbpDfmeipUU4KEBN8Agx74HSksNVG0kB
         xo7gkgNag5vr/JBYEUcEXf8xc2gMLqQRaBjq3d3mfkRRIzAnjbzIq97xhAGWTXfT3VtC
         rbUA==
X-Forwarded-Encrypted: i=1; AL+hErGix3sRzIkP0X8W73e8Tcak9T+JA7HHQ1xSA8/uf3ajTd++4ELtjTTZg1hsT5FjhmhjR8/D9jV7yqCLYJ88@vger.kernel.org
X-Gm-Message-State: APuU4Z/9RsD9pGRql8UA/V6lw4MJTsFp9bmAraKY09+rDxgc1NZsVVqz
	RWUx1a2husXmNariot1ZSViQdOnqvDErY2vmIBhCPEK+1Gu5Q3Sx3KLD2DkvLaHy4A87/v0sp0M
	wqNHXVPzkAuaM1p7Po0Yjbo4DHSgEWzZFakqAWTXXLtjWfMUBT1St5Po7UfRftfdjzu142hOIFJ
	xX8ELpclGsjp9hy2KBCsj2yZcdhOzm/0sF1cvKhjFhvxY=
X-Gm-Gg: AZFdTZd1iq8/bYvYlFsPND++6oYeOtmwMhBElf6h47clxDKNehfQrGsmNd2lDBiEIGW
	JmGFytfwaanxcQVcOhXROn3DrLcRxVSn4XcZZbWMilJ+ZIv1MSyje/uJCyPEA+gzhr2pHlA6oqK
	/AxzQ2u8vCsNipjDpO6Y3p/cJTMrZqG4b+rLzZdq7IbArQCKaeBrFHHqeVQS1vzA3g9em1xq79R
	IGcM9K2Allh8+Qa47MqLP5Wy4X71my5XdRqbNUVS5PAmriuPf93DbMOQKEOB4jdQLHoY8EwDe8=
X-Received: by 2002:a05:620a:6c15:b0:946:c54c:f8be with SMTP id af79cd13be357-949ba823485mr6501269785a.8.1796208406945;
        Wed, 02 Dec 2026 02:46:46 -0800 (PST)
X-Received: by 2002:a05:620a:6c15:b0:946:c54c:f8be with SMTP id
 af79cd13be357-949ba823485mr6501265285a.8.1796208406459; Wed, 02 Dec 2026
 02:46:46 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:46:35 +0100
X-Gm-Features: Aa3M54oBSTQQHlSecIDnOh3kMOEPDG_91iKWtSYX6TPPIm3rG_pKzQcfCoXTfvk
Message-ID: <CAFEp6-1Jfw4OKAYoYmoXe_RcMkgrA4tTdJbJU83H1BxMJu+CjA@mail.gmail.com>
Subject: Re: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfXw8FEdTh0QSYh
 e+kuwldSLXrnp31R+Gi/gm5UswSp9BegKTcay2ipTgtM44230ocuDUajK5xsIA2tNY7VNOOnW8s
 aDg5J/YUhSptxzZjLjKC5tkb+M8USZ8=
X-Proofpoint-ORIG-GUID: ZNKd-8Lzrf8vnYeTiFVnL-jUPSCTggJn
X-Proofpoint-GUID: ZNKd-8Lzrf8vnYeTiFVnL-jUPSCTggJn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX3LGJrVJbThSy
 fsgluYVRNRjI9IDHwnTbJxOsbDgAJ/6I4MgoBZ/bKKbaXEo3qJICkGWEoZ1bIX/zAGpsFmMwpqx
 ZN6MlX9oewAsfwhen0fsMZ4wMBkRm93R3awRTlFLHVCrSX7zy6C2LzFFX241hgd/VChxBKiOAPW
 0JWhp0cQv6jBuEWixzd9GEIU7F2lLIJ5/OWRN3bnc07sEsnT+xQ98a5fq2APsaQ5Dgqkg/mEQI/
 v9Yqt9yUeDsr2UeFwIdu8LRln6jVqR9GTi4iTzYEZscMunK6UP7o9YciLIDFSEWAd802Zq5dsZN
 5QQSRxSH/VWN/d2IXIcr5B/Y/mh0W/LZ6wOXMMAvB8pF7ks8NtdkED/s+rGXJlE2zcWf28beH7a
 PTFzYwKSIM+HdBZW4uVI+lJXG08SBP28KCwdexKzfx+qnSCF/W3uOp9idStA87cJZVmzrm434/N
 pfutfyjRqSy2aJJLYUA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0ff717 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=uNJOEc8VL5cz-77KbgoA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

Hi Wenmeng,

On Wed, Dec 2, 2026 at 11:00=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
>
> Add support for SM8750 in the camss driver. Add high level resource
> information along with the bus bandwidth votes. Module level detailed
> resource information will be enumerated in the following patches of the
> series.

Why not fully describe the device here? It looks like this patch
introduces a non-working device.


>
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss.c | 23 +++++++++++++++++++++++
>  drivers/media/platform/qcom/camss/camss.h |  1 +
>  2 files changed, 24 insertions(+)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 3a5b7c665d3a913e06489e985348b38af97c2f39..b0a1ff5ec1f913a5af4478556=
33e5dd46a39de9c 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -4529,6 +4529,20 @@ static const struct resources_icc icc_res_sa8775p[=
] =3D {
>         },
>  };
>
> +static const struct resources_icc icc_res_sm8750[] =3D {
> +       {
> +               .name =3D "ahb",
> +               .icc_bw_tbl.avg =3D 150000,
> +               .icc_bw_tbl.peak =3D 300000,
> +       },
> +       /* Based on 4096 x 3072 30 FPS 2496 Mbps mode */
> +       {
> +               .name =3D "hf_mnoc",
> +               .icc_bw_tbl.avg =3D 471860,
> +               .icc_bw_tbl.peak =3D 925857,
> +       },
> +};
> +
>  static const struct camss_subdev_resources csiphy_res_x1e80100[] =3D {
>         /* CSIPHY0 */
>         {
> @@ -6403,6 +6417,14 @@ static const struct camss_resources sm8650_resourc=
es =3D {
>         .vfe_num =3D ARRAY_SIZE(vfe_res_sm8650),
>  };
>
> +static const struct camss_resources sm8750_resources =3D {
> +       .version =3D CAMSS_8750,
> +       .pd_name =3D "top",
> +       .icc_res =3D icc_res_sm8750,
> +       .icc_path_num =3D ARRAY_SIZE(icc_res_sm8750),
> +       .csiphy_num =3D 6,
> +};
> +
>  static const struct camss_resources x1e80100_resources =3D {
>         .version =3D CAMSS_X1E80100,
>         .pd_name =3D "top",
> @@ -6454,6 +6476,7 @@ static const struct of_device_id camss_dt_match[] =
=3D {
>         { .compatible =3D "qcom,sm8250-camss", .data =3D &sm8250_resource=
s },
>         { .compatible =3D "qcom,sm8550-camss", .data =3D &sm8550_resource=
s },
>         { .compatible =3D "qcom,sm8650-camss", .data =3D &sm8650_resource=
s },
> +       { .compatible =3D "qcom,sm8750-camss", .data =3D &sm8750_resource=
s },
>         { .compatible =3D "qcom,x1e80100-camss", .data =3D &x1e80100_reso=
urces },
>         { .compatible =3D "qcom,x1p42100-camss", .data =3D &x1p42100_reso=
urces },
>         { .compatible =3D "qcom,glymur-camss", .data =3D &x1e80100_resour=
ces },
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..18ff09834f57092d9fa7498aa=
a16ae154ae99e94 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -96,6 +96,7 @@ enum camss_version {
>         CAMSS_845,
>         CAMSS_8550,
>         CAMSS_8650,
> +       CAMSS_8750,
>         CAMSS_8775P,
>         CAMSS_KAANAPALI,
>         CAMSS_X1E80100,
>
> --
> 2.34.1
>
