Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338151;
	b=juo6yuxkgeLKf63o4c1qU/mCmgVjDFxwsE3PY01mU4n0ws+x67i57o72uyTM8j+SAPZC
	 emR3YeHV8R9UMZwLN3XwVufbxrL2vty7hSfJu8EZUe0bRjXCvb5kLROPn+WONJHuURjEX
	 vimwTRmz1GuFe6UUZH8uuhPz/Bz8lhZkXOpksFUBlW8izHxiHxcKAcaDhYfnIs6yBy1++
	 dxfGNhsfymzak9Y8rFTDEvnNEonkWMBqBEMWoQh+3sh1HGtVnnRSU/6S13ImfN6DracXl
	 cgZeXwYVhb41XuRSegW+buBaHTIq5JQAa0xrbs/s+j5l/azRmI3QUqIWTtf1pKpcCSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
	b=ahc0QopMGLVkLQgpOlwcGW/BV3am3M+sGcyyoqenBT3L/QaqHwMojDWYBOXXhdTHZMxj
	 Mm/j5e1rZUaOhpJHNKxBvRVWbYsX1bO77t1R+cz2sT/R7agfTp7rQpTBRU/zbp9zQ5HDg
	 zXF2w2DC6iD+Lm3NFCGck1tUG5Rop+8NjjSTUwDjIkDl7+GPOs+LGew+KuAKeRwOmtXRY
	 0VuFzwt3rbuUzY4gUgjwfjdEnKjdNrRZ+6YFLdp3BrSyRlRCIBZnyhCNX4Z+rE82sn6BV
	 qWbWw1DiYhx2j9G5DQBP7q1L7JedBCCibWT3440ZsGLKKjpvC9YgXqkzx8/ToLEBjTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEzDVorB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03205606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03205606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Be5rt1Ct;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEzDVorB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBkPc11749005
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=69l6DqigmS05FxVgit+kjl4k
	Ze9qfeDJMhQ1Uj1GAKM=; b=Be5rt1CtA0GllWlsko9JePV8HkTrEJFutFRxb4Iv
	UUwxKC8K4eAtYL/9TkL7UzZUcngBdVQiodAg91AtnULqbVm6xRgJvX3+PTQGtNh8
	yg5xL5IoSF/9Mf5ZP5YbovRh00OZFhk4t1ql3Km2ISoxITLEl7Kka7jsfimtuI03
	teG+qcDMCeRrgiaTWrgSTLpcNthdIl260YLiAjjMVrOOFanzke8jfyVblwREo0S2
	kS6W5JkRTO7zZs7xrL63ZRHGdxD4xZ0Y93S+DmEVTMh8Qe1YKBdLUNlTdyQMRnof
	rSALzUr7118wUjsdLOHt/C7M33LVBDqK85EMk7l0AW/vlQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1k3x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:35:48 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db153cacb6so296732137.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338148; x=1797942948; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=AEzDVorBMF61E/DJGXo2fDu6rBg/4NwGR72O43wYyI2/0fheRqOWW6h/w0oq6lfQyB
         hAb5A23habomfLGjspeq7Bvay6r36qnw6XNE1cLvpNPpNdZzqsPzyGEtsrl4ZOFTwmzy
         mWJ8nEo2fTL/vD19istU3W1wqGnR5A+0c4IdUdDmD41jdexu0kmejjohPCe4UGY4fgyj
         kqqfOdg6I8qsmELl72kAR4KS4+xhS2ll9Yqfw6zS7o9vulVQ+wm+YyMcJociY34nFm+P
         IifTy4TxApHdjA7J27jeM8MVIVwOGT+kTR+xKn6En+r0G4kx+otQhWHWVT2xEld8CgVW
         7JCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338148; x=1797942948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69l6DqigmS05FxVgit+kjl4kZe9qfeDJMhQ1Uj1GAKM=;
        b=RMYo9i4702t6PoTqw+E6Da+KU/F5kF+8tsshDgKmnSCQEZkNxsNT1GhowhYggUViGy
         OOe9Z113MUjXEpnplO/FRRl6fqz0AEumgWG69b8Z8YQKsIDbwNYDHgOWptqmHFxxyzuK
         PeTSkpuk4CVLnxTZ/SUDp6AaD49sEcMK1Btf6uQgVVQfBiQFa11r++7GOOc3Vu5ARBtm
         djwMt5u+NcBPhSWmiUFNNUmgybct1PmwHpcjP95OD85ziln+ILxSZwnqTk47veDTDikc
         /IQG4TgKOROeKbrmU6jxhmxBF3BmZDq+OtuedZ1/+UarDNC9MqoAFvT+7AUsR/mH6L6s
         YEVQ==
X-Forwarded-Encrypted: i=1; AL+hErHXs3S77+7BXok7+b37D4kkw1mMSYe5mETX9zQkCF9g2SmiLsb0wmSv3fJcouhRAbVwFosKPisZop8Lv/Ur@vger.kernel.org
X-Gm-Message-State: AB4q+uH544itZoSSVmvyhgWHfVUFDyJ+fVfdUYtIOEJjAWOiPjAdJHE3
	+bWw8+3D5c7BOlhnRTYnIHY0fWlAIm4CHNFDU9lGHUb61CFApgNdppWGGZEtxl341fQveQxwn9f
	bNeHwToDJFDAIhwcl7erZ2mDise9IWc1Z+aq5TPcmgiSLqbhj3z2/eDsqceBEwku4tfGo
X-Gm-Gg: AZFdTZfg+nABmC5VPFvQZTmb9s/zd0BKXH2Qg1GczWjhCEP2NYlyD5b0EPfuWf1RjYU
	fLh6VicXgzrbzWLTX4/S+6NkB5hB/vqCAPNin9VLbvhZykdnuPptsSYcjFqngJ/wzDWp94DnhgS
	4iMEqhT/qJMw6IBxmgKGfTn0HgOFgSd5Blpvy0x+GLoV/uR3t/2OhU/8YPHkv52NXRb3rhiJ7It
	rUy7e7rgggjv6TUV+3gtxB2oLZ/JSHlak0iXeqqlhpKHpHZkD0WOLYdntN4XMq4n3j7xEsaVKNx
	KfMBnJGe2fnSqINX5wohHfaXSOwyXTT6Vs1q+Ct/dN7Uv8+3uLZDkWtF+nNJgMH2cVtAmtrqZ27
	JvaaMC7sx3qIU56B1Iw4/9y9IUhNzVqIQRM+CXAl0LACZZ2+nDlLZpOurwl07Wqj8qUQAcaIkbQ
	==
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104038137.11.1797338148160;
        Tue, 15 Dec 2026 04:35:48 -0800 (PST)
X-Received: by 2002:a05:6102:580e:b0:7cb:bc5e:7d9f with SMTP id ada2fe7eead31-7db8e184f43mr5104019137.11.1797338147577;
        Tue, 15 Dec 2026 04:35:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f66ccb7sm4189165f8f.58.2026.12.15.04.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:46 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
Message-ID: <msearr3ly5nobukljigwyhpfkl4umx5fwkusj3gcfd47l3skx4@kr24gczyivrc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b213424 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXyrkzBcdvSAH0
 ykh5qduaVss8ZVZhwngqFKykSAUsQdc+09l8Twwbe7ngRiX+xaKOk7APA50WnDIcnrTEy3Hsua4
 /AsZWGFRkI8hwH+gTKr8MXiVDBgn+tvEJoDAKYiuE5BFHHDkjBySdid72Ykravb0uprlXIFzkIB
 srAAU2HoEv1UNyyMuIRdvsE2ThWdp0upJdbS5RXTqIQ/0UxV5V7jOKKUmGDnnv+hRt8V7E61M1G
 YILFi3IJglYjHW4TfzOJwyMwo+zmOTI6FTKoCfsslbhvTPcUTWJcTVriGRoj+yyasdVbkdhqVyS
 tkKUkxpFSG3Z/zEHNqZ20/mYiQjcI3kE2kMsABMtSZQOa3gj9VXNaChuT5gm5Gu9aKjR+YXhD/U
 tivc3ZC2dn9JBmMN0gwcTNvDZZgUxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX15hOrma44COM
 mrNV3NkRb8JAWBwpxdMQTDNz6JWLfIqqxD9B/oLUedU+h3C3iNVCp5X6TJirLb4NY5Q2fLSGSwg
 9wGRArjvKmUMBABUzf8DChxSShSmrwY=
X-Proofpoint-GUID: ubMr6WD61bmL4VvTfSNs64BJ6evXU63c
X-Proofpoint-ORIG-GUID: ubMr6WD61bmL4VvTfSNs64BJ6evXU63c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-10 14:20:48, Stanislav Aleksandrov wrote:
> Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
