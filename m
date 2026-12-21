Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860672;
	b=HuuSHf0xM5fh8Q0hkGOF3AwWYo7cBWq4Rlb6JWX88rBJn3uawjHdGCjXtZLiNlNN4Sfv
	 WtssxMiRovZ45+GFzXv/CWhUvwgbK4waM33z8mFuSyCyc3CPfLDnfs3AnBlN3erEUvVju
	 wsXa916M7jKtf5MhMXCpvIyhA4vipeYEtabY22YRm8ga4iIJ2i/fDRQFbYJIj1vFlrkIe
	 DzAqbFeP46G7/g+K7iliY2ue2PEhjUj7HHIWc3vH6k6HlihRd5fgLDxAPrbP+ff/EOZDY
	 zz2hrVDXZBc5Vvyd7RmS7tcVECiow5djfns/OrqulwqY+H7GezzzeKNE2Io/fdfWMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
	b=rH9QFMVAbhrhB577Oyozz7iwVp/H7+wyqWEDcXBavqxzawO/CNXS3GbV8xprnp9rCgdu
	 DdwNlbh2g1c5R3Td2AxsB2PBBoBeAB63EB4sGF6D7FOm3b93r5zLd2Q1fPFeGWY3UhMzM
	 K7tB8YcB/bua1bfkfkMD92BAdPtayZ0sf2bFp2wYtZKFWDg1ecDc+CLBS97k5XLXDeUug
	 9gcfeLeKdca855F8KpIzFgU5lWvmSwkkqMp2BYSmH6fLXRslJsY0ry9Bojhn3lT1XyDkn
	 q+r7kpsUDwU0V+fKBY2+LkM4wY9AZBs+XNvrCFMqVLUK2H8bVk19017fCsP3mY4PEHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fkbakbW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XIRLXvRA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A393606A681
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A393606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fkbakbW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XIRLXvRA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV6p12925644
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=; b=fkbakbW485BblQRS
	NM5X4sglaBxm0ZtfJvB6Ux8TSdS4Rg5kLy7nJ2GzbtbSbLA8+27Bdg+3TV6XPtRI
	3I5g1ER84bP2VGeJWXXDfppYSZBgXbIjJrw0WTjmWEITNJBNj/AZYYi//jqsvxOq
	8o6dWf3hfYI2llb0VgtdiZgqHlCfB1kD3dio84BpnNTnY2zUAWk3wpQrUHpJ8fBc
	tubN4LbG8USZcJIpbCAS2UEWthrA7ecbjyPTa296Zi9kWzOKnmVKEMJQiIiVW6Qy
	OlUSJT67M5z2lXM8thCS2m8JdmQNB4NusFK2/DUELI1fxaTOE8XJQY8uKUCAPYRj
	7TpFZg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jscn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:44:31 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1c90109e7so61264e0c.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860670; x=1798465470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
        b=XIRLXvRA7Zf8w+DeKKIwDIZUoO5viXkX8P8hPGz3rEehIc4bKEj0gfvqU2Hif/cHAD
         dvpY1jwdGHRkIeXb3UCo/GGdg+YBcvOYdnS6Yd/8nQMd8TJw9vXzXGd8j9IFikrxUsIq
         C+atunqRJVXZv3oDum2TBpBOXpAe8NaF9W070phx4KWXayOaUB07zfid5PeUFD8gjUbb
         TXdxvMyTK8m1Tby/ItOyp3ZKnk044qnHbG2jA6zalHewBGtI9h+C/nJCZItyy5htfy05
         0fBHNYUEFm8K2slh/LRM/djOotIyo7t6Awkp3VtBVgxMHePID7eDThFVM3JUQks4RHhb
         PSpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860670; x=1798465470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
        b=zJyp+a9YNgaScwg+A18pD6mTovFuBNqKqvTrZcvVlPDHhN+RPWQ5y6QmTM4iG/NBfR
         2bjTYniN+Q9djXJUwW2/GHWB8Xo+r5QLsY0AdV+Fd1zzQciWoJGkvIR8nb0TA4TdDq5D
         DIheQhbXMveA8SpGe+o5TKApIaHKt45shM6KyEXut3qcmESrunE0ZLvnyx9MccObo13b
         REo2/OtaLikZnRC07Lx0CqQOfnITAEjZ20aykv/elE6zb4Pr4sYivfBPJoSCvxy4dsO9
         OBjKiVJTIHLmbbrhryaWkjvNWxmWmVz6EZWw8Zf+jRlXeas4d6PYlHW5/jSD+p/TTktm
         kQ/w==
X-Forwarded-Encrypted: i=1; AL+hErG7/+nd8MZh+FuKLEgfWJdG/Ss30/hUU/2QYrEUjWUg9jN+uTc2HyYmZjlQKGZOZreaK3xy9a623uXU1BaB@vger.kernel.org
X-Gm-Message-State: AB4q+uEEbZGvZDxrWsguejz+fj+lnKI4jNr8J2u3X1xTqHnfPSZDHtqJ
	bCkYjA1er+qwiWRKaDI8PIu9PoCgVqN3PeiG9SHtKXwN9L1u36K3No59sYrEYeYyF2dgPZgVeXs
	tG1SLyEZG0QLF7jRzAPYC+HZoJUjv6tRRJMlhyHCzsKJ3zjOdr2LMCUwJ9aAkljhmjVSFwr2Wd/
	ha
X-Gm-Gg: AZFdTZc5/eJW48L1+naToqdKPl6tAbRsdEDtRbNB8INQb1ce68jbeOVP2kpzNTXMqYA
	ewqhwejtapkoYac8/xbmNzmYfig+I2mt5KQVp7kdHWgOQc1mr6JKB7GGdVPkCvynlNg3UMMA0Jz
	EPlvYIlhaXn6WC23+J/s2ylD9ZMrhkf+uiceXths4T8+LHa2veJoYq6iqAds09m6q7g5VGdkSWt
	cq098PTiAGCXqe7DFF7Fta3BV4S7xDuqm9Y9OpK8eK/NHFAcXQjwmFIMi06zp1wKuyvgAMOXGqy
	Ae9aNM3kyF5mcr1aRK7Tcn3hPs+R6MGzNwiSSqL75uMTZ3rq1JOrfC7plrOaZyZNVIeVXSmvSmu
	S++cYpVU9lDB8eet/x1a61YmmwTqldaTy0+VxIgmf7/Oyfm0AxZbvomQup4ucEh/1YuaFn3OfFk
	XqjQMLsw==
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr2066602137.0.1797860670346;
        Mon, 21 Dec 2026 05:44:30 -0800 (PST)
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr2066572137.0.1797860669875;
        Mon, 21 Dec 2026 05:44:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm962527a12.25.2026.12.21.05.44.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:44:29 -0800 (PST)
Message-ID: <f076ca13-81b0-4192-80a9-b6d5a9cc4cf2@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:44:26 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] arm64: dts: qcom: Add OnePlus Pad 4
To: nergzd@nergzd723.xyz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-6-2476ee171ea2@nergzd723.xyz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-iceland-upstream-v1-6-2476ee171ea2@nergzd723.xyz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: RRay7x2chb2I7se7G-nr6zxIdSbz50PZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX8D4MNoM3zPIl
 kobIpsXitmpqbMqV06mDHQsP34MiEzwrgWMZALU0Ik6xiMbGAlzeAVlCiQxlKJbeAAhDD5kQAns
 clGrhJkVn+jy+F2SHhCUTU2/BZ0FbdM=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b292d3f cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=_rQJ6ve5AAAA:8 a=Lsq1y_FD03O8s14b64QA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22 a=7rFmtgtqtz3bGJy_kAKm:22
X-Proofpoint-ORIG-GUID: RRay7x2chb2I7se7G-nr6zxIdSbz50PZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX1MK9pRk9kDCX
 Y/UP0fiTTCeNv1p96g+gkVdl5pHBHpUC9AtILGTDO+wFWQzwm4eMtdrWgTbGaoC9MpAsWah5CrF
 XOvHp3C9nsnbSHyQnvK5q3F8XbZvDfb1M/gIkodWoV3A3CCF8n3SW915RaAP6vUYFetQY+yIufC
 8c+zu357+O/PCalIAY8Gb7iNRB8ND+FZhs3MbnMeXR5njw13QhRr9VUH27c2/voCMdJ+AzZiF3W
 s4YEMl501PLSwOUWyAAvGA4mHuSWay1MxG/ZFTMjBF/HTqMG9qu4Ot1NsvYiarcZi3tKLNVrg67
 91++G0tiN3yTR3orGaJ6yq56X/b8hbL0oI3l+UeDaqYCRoSmCzmhUmnm2/uLqgplAt6xqyJ2pbw
 JEhyw7X7gZ9pAho89nUnLoERHYkH4COBFgelj47Wt3WtjTuG7DhtjQ85J0Qkoo5BAMUCAE6BI1r
 7nHd7JijdayllvBYADw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210032

On 12/16/26 11:27 AM, Maksym Holovach via B4 Relay wrote:
> From: Maksym Holovach <nergzd@nergzd723.xyz>
> 
> Add the device tree for the OnePlus Pad 4 (iceland), a tablet based on
> Kaanapali (SM8850). This variant of the SoC has no modem.

[...]

> +/* Level shifters of the TE lines of both panel links */
> +&pmh0110_d_e0_gpios {
> +	panel_te_shifter_default: panel-te-shifter-default-state {
> +		out-pins {
> +			pins = "gpio7", "gpio9";
> +			function = "paired";

I'm not sure the upstream driver supports this.. although the
bindings contain this function

Konrad
