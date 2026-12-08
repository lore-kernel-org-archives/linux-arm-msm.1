Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735508;
	b=TGanQHHo5PaSYwFtFQjNYmgFppzSaLQ+zYoQwYBh6oxndhZQyPRlskq0e9bnPNFRrQWp
	 qnlzfae78au9GJTNiHf/NlNSejNnrlItMnC58RHovTijSxNaPSAE5mWbt1AfzLMBzH9fi
	 pNW0nfUE49mAC2uv9ZD2bXpUt3v+39xfmIh/0Wj8RYJiWcKnZXqG2kUGJ92txt75Ia4o7
	 KHGI8ib9RM3wSFjrfWx4z+T73JSRjGPS/XXxzHgUILUyDOwm0YCTOxByB7VXButoP/qqj
	 fLauyg7P/V1GpShrcS4dpGsA7u0c6vzPqD2l+4VeIlLVYOhFRVLghJwYMl9116mVK4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nxV7G+Ns12aMa9kpfclH43pPrHV4pEpu9Xhj8gYEWAk=;
	b=0jwnZ6IFsIRR8WZ02LB84o8ZUkAxngSsuh5Zto+ukGe0NjIo+J9m5T706SW5ZV+tKvAv
	 ojrCMG431AM9MyR4LyAL0s6tVwgU5wmBvTjh7E+4v7Aln+rNUaAQozQlVMh/wsWkauIHo
	 sRpzotaSXaVXzqksMrjKqMzV7XCzfQu00n+bSydth3KmeCZpqU2V64T5lxMlXWEVKEyiT
	 /itXArfjYz27i4Lj5W718xyg+Pbf4CsZyIYllL2u+Xq23ud7abpZhElcLH/7ny9rXTrSV
	 Zg+G15iEcLh8Br1eNk4IbV5izNbovJ1tLrojzBRvBw4aqBElfSPO9KkU+NjD0x9nJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erMjUFnk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCKylPYf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC73606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erMjUFnk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCKylPYf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBFOI2830556
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 13:11:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nxV7G+Ns12aMa9kpfclH43pP
	rHV4pEpu9Xhj8gYEWAk=; b=erMjUFnktK5AVFKV/Qd3AIxeBS+vGS2VMKx9rs9v
	SaJWIcv5e+X8NqL/X6d7DgyofgHJ4VIM7H2bo46P+zZbEuqasrLiDtIomeRiHVCV
	rniRZzfjm8m9rBwqcLWodbNO+Mb+Gd1iBclU+2jSYmONe/giDn4FWJM7GIbR23I8
	RAPGUIZTyGm3zLqkz3lA5J5IaU+dwX6ZbRYxLLtVpoRVo9XK/jvv7M8jxiWE5Tx6
	BL8MCVGSVOs6uYd2HMHqzn2p3mIHJBNhREwVn9THNeNrfIMSEePn2216o/+fzHlP
	GX2/ZUqKI43VHnCaWUtcIAoVVZVxvtRYl1my1J5WEgK3Aw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcu70f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:11:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a759abf35so823639785a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735506; x=1797340306; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxV7G+Ns12aMa9kpfclH43pPrHV4pEpu9Xhj8gYEWAk=;
        b=UCKylPYf0B43yy2LpA01t6by7xr/HuYv73nMmrBKNIggNRNLQigo9qtsw26dg1xIdM
         2MEagTodtqgUMJQiBirUBlCmV3v4VZ8ajgaL1fGvFLHBJLwbrdpKNUiGEdHslkwKJkPg
         6ozX5I5Mfinq8dbfaVoKksWTuOmfDyQxwegnjLYK4CPrR+zTz65z8gjTH4CzcxPlgWJc
         eVTK3ENhKX07ge6LIBM6ZPMVkX9L1chFIXUHE+9Gx2F0/2n6581giyVohHVsNZ4jU1K8
         3Frs0uSbrsUf7Kkf6UfPAt8t4gm1B8engNr1K/Kc3shhzQX/MbN8IoHghCi9YKzleDNW
         v06w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735506; x=1797340306;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxV7G+Ns12aMa9kpfclH43pPrHV4pEpu9Xhj8gYEWAk=;
        b=slRKVGWVAO9m2SpKXHsakIP1BebgVHdY2TuQ3YHRvbCNcu6Jo6nKrJbVrJemv/tbv0
         MzSHGFJw5DvafPlKAqLTR8/89suEDtEvQg7zjsAKi6ZPVnv6TJR5mwAKSuy1Cgn2f2eJ
         vnq/I6flVO1KHqJOJLOHG6M8kpAu8GEDjtrEjPF3qFl5GD0/DYYMTZsg2H0NL+r7WExP
         jCSnHmVpSQeZBNdLBom17T5zPDotdBoDiYqHF0ElkxjpBHqm0Ced+YgzYkTj16/GS2fG
         LNtH1drvh4lCcyobrzFykdRT8wjpj9h/2EJ41s0wr1KtpSb8ZFaZuYygcNh+EIm6JPuN
         +b7Q==
X-Forwarded-Encrypted: i=1; AL+hErEAeXMk8updVV6UVd68prtvOWMPO/h0n5NUzoq3c2lCUdtKAB+BcLD4kGRi8juJiXQxJDAUNMP8zp02he3H@vger.kernel.org
X-Gm-Message-State: APuU4Z+0D506A4rg4CEJpkE76DG5bew/kOhUm3+rE3/U6ZXOUH3RpAVp
	LVnvuMjft7wlhe39isNLSGlSPNOiaO448v6fu27vPckfV53iTcsaXpS459dQHbZCz8x1aIWFxdz
	opizK8LmczKal5v8hEbDpXXxnEauw1S4bVCoS44KN9dZXaUrRBHUDMSNm22F+LO3KnPFE
X-Gm-Gg: AZFdTZfHQnp5SS8nzcZOUIBHsQZoD71ZyxqT7ggOYx2K79hhLORIc5xswoFUhK+JfJW
	sref/KseHfr8bAfyoNEt+03DUhBcb/l6yJ/wqEyiqiu2rC0C44igoBl18z0BJr9UsW5vyWi8idY
	K6JdcU9fmH4PlsZOme5rwWUABzFiTG9tZGpfScH5NKaGKx/DfGpOA2qNAoK+fXvWuISCQbO0W57
	mQJqTHiman0Dv6roUmFLE0wQUObN186LenzPD3a4jS1UTFpHHGgJWX7Q4ctvKp6jm3BkuIWQDJB
	8ra4/QgFC+CcgIIcUbWvGdsBMHlvdNk917T8evWtm+xRoJfTp1vNbvypfqfoqmHk/ZdRtc7rw3B
	PugtD0wy8VP5DAWu2hZKk10ByxEdrKiBd39BbSJY72xMc1vvKNAPF0KNOrPGT
X-Received: by 2002:a05:620a:410e:b0:93f:1d5:9973 with SMTP id af79cd13be357-94a82f44f0bmr2011675685a.73.1796735505904;
        Tue, 08 Dec 2026 05:11:45 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:93f:1d5:9973 with SMTP id af79cd13be357-94a82f44f0bmr2011665185a.73.1796735505021;
        Tue, 08 Dec 2026 05:11:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e62asm165454066b.28.2026.12.08.05.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:11:44 -0800 (PST)
Date: Tue, 8 Dec 2026 15:11:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 02/11] soc: qcom: socinfo: Add SM8845 SoC ID
Message-ID: <gtqdrhz3zbggfaalyjzz6gnc4uwapjfrxo744y4sktx3ia6q6k@i5flxafshanj>
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-2-144801dfad7f@yahoo.com>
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
In-Reply-To: <20261128-molokai-soc-v5-2-144801dfad7f@yahoo.com>
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b180212 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=SZTqETPh-NpWm6PcUCMA:9 a=CjuIK1q_8ugA:10
 a=jFuz_R-ZVVgA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: enATX-g00JqxS78Rdvabcq-dF8O8UGQ3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX+6B42NlGyODJ
 1Va+vAlmRLT11DWZe7WOjyLCwUKd1KeiLeQBRUNSw5fMUvYU/vyPYx3Bh1Rfr48+C5x/iQWYhLf
 M9DzjPZHn+QsuwRtbtV+lXmEmnbHhIM/gsXNnlN2ZfxmnOhjL7GXVMVJJwMyKqVsvPC+mDuaore
 WhPf6mYA3lpf6c3SpyX7hMxk2LkvJ3QPdwPsBEk7f2v8eiPu14EvwFyeLT+DzVokpWx868RNBjg
 SVde1AOrvznD95hy+JhLUejgmPL5ueaa1+hu8/cz8rIakFDPkZQGwhuMT+9SQtNWqhYT+nBVZZa
 FREbJZ4N/wsJlq3hdW3ZiX73mhem0/K03nPNkp5/zMvoSyOUeb9CsPzjCfJ6W/bI000j8ov/4pY
 unR2TskOGuuxG+ZhnguqsqZYgxl4oJIyZoO43UWh07E3cHVzrBDyccWo4KjR4ED21iaHPbVyOQR
 Jr6pS+J0DPUakzp3DsQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX8ooedqqAuv5w
 r3sMhK+L/ZFUFA0Go3UAokrlQMt/vhP+GyOFSTN1OSK3Y48oF2zQTrIyAGstkSUV+k01BURSQFr
 jqUHgl5fkNYrA6Z2++QeYfPUXswOl6c=
X-Proofpoint-GUID: enATX-g00JqxS78Rdvabcq-dF8O8UGQ3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

On 26-11-28 00:09:22, Venkat Yadlapati wrote:
> Add the SoC ID for SM8845, a variant of SM8850 (Kaanapali).
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
