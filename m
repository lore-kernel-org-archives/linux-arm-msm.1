Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925663;
	b=A1sZ4ASH1eJ55i7NwADL8uwNXlJCfWxNxN/L2Cnb1s6wByUG3W7D/cEW3NnBNxnT0q4z
	 ewV0XAML2dxfmzi0PBMuZY05KUbegmHMuhtt8uPmkonJk7/BTAkeeWG2WsrhRYmEKjTRz
	 +lCIFU4o6WjY120ldVHp4KJ2pE9FlfWCo52YwHMHz76lwqQGdw7sC/f1bI00OGl6FTGlK
	 FohdsFVHMIhjGFN6DRoky0Jept2plLHfyE4d/wUdSum7zuJl7IDSlY6x3OMb8FmuvlLsh
	 lLNnn19ry2DGoRE+U0Y5hG9gPWK/MhtnGDx/gzfDYsiI8+tBAUZxVu6k6CmNu5seJ1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925663;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
	b=26qdfeq6watkF0jrTEtWAGrpbAOUBimfGsF21xsxFXNMkFb4BBVYnZKmL2v7TFm9q2y5
	 pfLjdXu8nKF2XuN7LBhMczxqSNa1tPcNLIxcZXBwZ5L6x8b8s/8tzpByR9yvnKt4HNbbZ
	 e0FUtVVJR2qyscKs4QffErsJ03z1K+TjLUNWGy3CHdfbysRjP6DG3ffk4O20NsHDJaoiq
	 rkgGnk4EFwQ6RM8U6i6rz+6smUG2sq7bnUqelrocRW1PzZXR8/0NGmyVPAyp4maUGAMLb
	 NDYm4OuQI6kPSJHDu0UGi7KSgeaAC2M3h8+dk7wUsjrODBtNvbWx7cqmbqpM0p3IYSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aqAmLICm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KiPUs/Lt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA527606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 18:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA527606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aqAmLICm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KiPUs/Lt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAH8nAr4013286
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 18:01:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=; b=aqAmLICm3TeGMU+K
	eSQ5g27DbMYHc50u56EyxiGf3nEKqyTD+WTj4Lpp+eouIfcKWU4dnRQmVqWo50SV
	/8qWnWbV5wEQXhSHbgc5hhMe5odVx6RyDAql1SxwLoVll+I22sIMYNg2aY3OZXMs
	Zb0qWBwctxJNktUPs7uMPKnSQ9w/ZisM6fcGhKigrOkSwSxBrr9C+N/ENjbOHU9Q
	MzkfCxcdKV46SnkumBfKjkq6MTEpkICsNYFKVEPPmFjX0wfr/yWcZtFxvMNhZPo6
	EtsyWGZTM0ym+HZiw+SeJ+ZPy13ZmvIfM/Zh9uYzo3PXfjjHwV4N6O1rsRRSHyqe
	opY7qQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjeb3bh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 18:01:01 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso895083b3a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:01:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925661; cv=none;
        d=google.com; s=arc-20260327;
        b=HiixkfQZskCaMQtwAik69W1PO1GYN319lKdI5/WYi3fbpuzRcThxnwnq0w4aiRtP2T
         GJ9GgErNaYLtlk5vqsHQHsOPB43d8UsB8xN0oc8aB2TFPl3aMq3TCPe05n2nxSCmTZmv
         N5XbgcM+OHOAE0MGuqnR8VGubaBko1sucRlL5ikheIOyOIzrbW6PXlh078TkpEUHcoqV
         Kn5rYTaNxZEROughKpqmKR+leib4V13KdWDKwgdKBROt3uWpLwiCmcFWMG7cnjwOvx4w
         /9Uzuiei+SsRnHNBRWK6Dj618RbA0bPs7m0UpMLv2OKoZ4fPbyb2yiH3M427Xx2JMxcF
         cF5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
        fh=sO8XOSG+OUf/6sypN+tc7BIy/eqAYEzTmrwoRPORr5g=;
        b=T+RYUX9rA7nDteQYjCmBUTn5/7WZoYnqbS1Pvoydyzg2ajqj8DVcIaDH7M0HWFclmF
         W6iHZ3Y9B4Tk9LXE/DJs9Qmfl3+A0jGKjoG9w8qDa43tjI05PFmD4sTUAZhjzc2i1yQd
         qOOpXnTzcN2+M1LNbwgCGd8pNrGzavRgW713szCohkofWT6+K4FXZwCgMl+sII8o1LSp
         pUXlSkpLm7bmRTV4L35bvqS5aHxKLYFTdVQYdz35sqkQvqgcb/kfP2gZu/RAKdBsCXlU
         4YkUjtXGZrydMMqMg/Bzl8gu79QYO60g/K61t6Ji+fdO496x6KtIZZ6AloQqmeikPSO5
         Pvpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925661; x=1797530461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
        b=KiPUs/LtrwJAfg6ZzGOtK5sappD3WUc1/aHO8n+sSC0Jufjyonvo9GhIYdEwNZY9oP
         S3dFtoA4W3DtVCH9zQuD6LphqqsVxQ0M4cl0CsGvsONTUF10gsEkwlkFDImeLelOFdAt
         itnQE/UNHfUviYR3sbP7B5Zfpo6sLPfFx96r5AtZXsEafdLRVnApFjB820SYX4m9oldh
         gqR5bMivnYH/8HuMZrwYqGEQx2UN9Zs4TUKVuFRVkt79vXOGkbtu4xhOxSEZkym5QASH
         YENfKuAxyVmjfjHNP93iwPYlqSASdoltIGM6xcqkk2TCYJ6U8bDRW8qCnXtxRMRzPDfC
         /gEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925661; x=1797530461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
        b=PS7dvf2tEWZQSxotiLf0RWJv20kUxFMelZX3OK4PSzZF3AmTE699J2317FdPRamvyr
         3j+/74N+xWvkTR/j2R64RyDhKm8kvzR1QiqSKb7ggRhdoMHICdAwCrLfC37+xt7t5TVp
         7l34srFPWz3kf4hPDJel+iSif5nis54UgznC5qRRjXmdY8zB5GRPimAVnU9gsn2v58t3
         r/kC6ls4gOW/UPawqqvkxnA0tjkV/UhXOmY5NZZwox6S9o8uLis/3vt4GRrah0aWpOub
         KHEvnStnRsZOjyv34mDohtAjapqbg8/ZXr1JJxSPTyEKzIVn8RQJfRJRGDTzsF7g49cP
         3+pQ==
X-Forwarded-Encrypted: i=1; AL+hErEKJ5035XUW6mDvsrcnD/wFPXbSHBwSJw5V4utzZlpwUsaG0WQxj4WkF8w8W1PChnO/PnVjZ9ldYGqvK4DC@vger.kernel.org
X-Gm-Message-State: AB4q+uEpAKZB3/85WgjrmBX8rFFSetZrsk0vZicRklqUJENPFY7Wb0Gh
	o2TaZEM5JtFGsYpa91wUCFYIV0UGTiGJHZdOYO38EAnPJN5eXcKI0VOi+8VDDyPk1SXxiOwda6F
	ZOiMdmJkKVvk+6ZU0WDX77DiUHNHLWaULrZ+LirSBEXGkvxtn/Avc2oW0V2+6rOiM9Bejv636n7
	1AJbL+vjdbRmLsKJc91dpLnIiG4oliLiIlfibQBsatRTh5Fnbx/pk=
X-Gm-Gg: AZFdTZdAOeJQVRolv8OzhZPCqzq11bmQjSBm3mdVkHAipPxmu704CnQlLKW09BvHzJM
	+BkrqTR5XdXdLc4bWLxGF0MtBNQJIOoNwK3TF6zoR5mwXiAAVG4ozmzmBR7rtivJwGaLfBsFQKu
	iiBHrJvWDtmrlkAMwPRNzAohLvEBJClTkykzDQp83m1wNtaBP+rtjDt3GCeg==
X-Received: by 2002:a17:90b:1846:b0:3ab:e588:c295 with SMTP id 98e67ed59e1d1-3b86f72732fmr6801010a91.42.1796925660940;
        Thu, 10 Dec 2026 10:01:00 -0800 (PST)
X-Received: by 2002:a17:90b:1846:b0:3ab:e588:c295 with SMTP id
 98e67ed59e1d1-3b86f72732fmr6800960a91.42.1796925660107; Thu, 10 Dec 2026
 10:01:00 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-seca-pm-domains-v1-0-013c28eafc5f@oss.qualcomm.com>
In-Reply-To: <20261127-seca-pm-domains-v1-0-013c28eafc5f@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:46 +0100
X-Gm-Features: Aa3M54p-5BEptCOgNPzynbaRRi_ON1-6FLcOL4tgaXyujKwrmlcYiB-_L_xF-ck
Message-ID: <CAPx+jO98RxO2y54u4R6K-uCw_830jigLKYhMgxNNdtPeqqp_pA@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: qcom: rpmhpd: add RPMh power domains for Seca
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, Tyler Baker <tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ae8dd cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=XZVk_FM2k_sRIF7Rx1kA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: I6MYcLIn0UjrHkzMZv9j85w0X8Vzgk8f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX1zarRlFpJnii
 JLPRW6SbZz+FEkZct/2h65Okd0k9Rb3kNVdkrxlTleFYj4/meBN1biDBzwKpd5o0krJFC6Ac47h
 KRia3wEagf7Am8ypzpn4rEVV7lqtZiGNp6po1X8XTWAu1ZckRjcTpTk5JskBGTmhz+sMqi52To7
 2YFjR8oIgMf9ZFN3CIXgGaShZg3Wqfn6zhvsRrfAhJF9jQxShJCUxCTQkKcs85bjaFoWripJ7m7
 sk+D0AeNBe0F2oJtJjqVHcJWYrgM3ZqAgsVbfDKeora/gHH/G77dyPmiTS0h3FdV/WQZJMYyKw8
 3u6fVvuGfqQU+p7OVJePg6mNDcmxaxoFQny175bmrb+jChb0tF+Ij4ejtUmHsCe1EUXCDdRCvia
 KCtrdPaFnffGWjZp1OF2s7wSnXRqURSTjBWZlLKU6GH7BUE3g602NtrG5JxMmEkrmhiUNO6iIhc
 OLV2O5kJ/Y43dVRgfyg==
X-Proofpoint-GUID: I6MYcLIn0UjrHkzMZv9j85w0X8Vzgk8f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX3CXzxedS7meS
 BNY8CpfQ77Tv/tzIXYYQX30WIyITTTwxOP5g9OUofCQgLDz2s4aQwH66OxoyFAtWyXd2M4/UE2K
 v0NWzALs0TfW+deVauby6NDMoGHLANQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Fri, Nov 27, 2026 at 12:43=E2=80=AFPM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:
>
> Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
> slightly less powerful cousin of the Nord SoC.
>
> Document the RPMh power domains for this platform.
>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> Bartosz Golaszewski (2):
>       dt-bindings: power: qcom,rpmpd: document the RPMh power domains for=
 Seca
>       pmdomain: qcom: rpmhpd: add RPMh power domains for Seca
>
>  .../devicetree/bindings/power/qcom,rpmpd.yaml      |  1 +
>  drivers/pmdomain/qcom/rpmhpd.c                     | 24 ++++++++++++++++=
++++++
>  2 files changed, 25 insertions(+)
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261126-seca-pm-domains-ef3383cddd25
>
> Best regards,
> --
> Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>

Applied for next (dt patch on the immutable dt branch as well), thanks!

Kind regards
Uffe
