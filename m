Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728547;
	b=oRXetC/WznuCKezuW7BPvpgd32KVcnvH7Q3scUolGfgkuAdXNZbzTLuYuBuBA3YvbTMb
	 O/+LII9toBI3E1NYN/EHZnZNpNWGuEqzYOT+eeMChdqxmWHTLdQKcdOvFoaVVsESYcDDD
	 gi/dVUpIsNMN7wjgc5xR+NoXMf0rnwwgAz+Xb0ankzOCuv7Ng3ITyAeFnyl3PwbEBcEio
	 i1++rdBpZyxSjUL5xszN8SBJVHIWgrnQ2aeOILoFXefLxrEdizWAUQ0Eal9EfQrCDkNvF
	 HY4msGHm25A4Ns57wQdKShsnTdq/uohkI1lBolUbde5DYeRxX441uyWAUfTjwmGiqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Upyzph+nhNRNyHRT4FVibJMVe4WJW8NVZvzrSyXJqVM=;
	b=eumdUZSYIfPu0Wh0Lj1FC/3qmmRtfUg+faqX7NZg4XoNIc+kERx/DqJ+netzcTHGjjoY
	 PrbzqaVJfKTiQnR8uaz8Dyedq2f50GPn74gO1g+TTrOu6Qh6XAcJMvqCL2bEjFV4KEPp3
	 F3bvHKnnHYtnzyRWSLRcvnEEiZDhTjO2WQVKzT7p5z6LkzuvsKybfQsLKliSsXnPD5Vdo
	 /qy7SnWg8uidevpe6XlpWCZksOSwkEeG4iGeTq33udjTr0VSFwLLT0VCegG846Y0VZq3C
	 Tl3W4+tw1+4Ez3WrWcVwbit4RfPQJENVSSrBR6eu6+CgOaPkgPWVzYYb8u4RMNWYTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YACD2spc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpoGWuLf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DEE606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DEE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YACD2spc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpoGWuLf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Al5pu956200
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:15:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Upyzph+nhNRNyHRT4FVibJMV
	e4WJW8NVZvzrSyXJqVM=; b=YACD2spcxPNErLAoun/dEeO8BezH4L06B73ujUcL
	CClFRB14C42NxlHUecdCzHA9hx5UJF9ebn8p0den3TzdJ04MKdWMNH8Rb6awHXW5
	j0rRqCBBNeVTTt6jKv52laqq/6kksuILZ2sfeC74ynFAVuXizD7Lq53PCPb5UUA4
	MMO2rNwQi8/aaRJLmUJjXCamjXMgFHK8LjwH5wCTuYqcOAJhVn0bXtMzssdge9YN
	EeyGWPhSGrSgrcd4dlN5m+9tEonxkrZ3tFBwvMv9cxVOTSFxZzgXzzjU1xIoEmMh
	KPJNIjf+MmJEUdP4yjOTzWTTZjTNToeujdKlCfhbWgk7Qw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcttxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:15:45 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a759abf35so801321085a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728545; x=1797333345; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Upyzph+nhNRNyHRT4FVibJMVe4WJW8NVZvzrSyXJqVM=;
        b=hpoGWuLf/Y4OmA6OyGZh0ZWBljvodzuKkHZMOg5/28yWLZbKXlcmAxKlUIle7iHuVN
         WSDqktaUe3bgtFlzmHskZylcQg5AIlartahcL6T+qfVtv55kNkl5TVGj/HCLYNU0r7uU
         evdci3sxfxjR1bCV/W3ukj8ZSWj3LfhRTvW6g0iyVHAAZF9twmvTjGlvEBtIVikUg4Qj
         EXTTrtOhlu6jisex5GE26kKw0YJbS+1QznjIRZwYL6o74n35XbRRzo/ak7pf9OHfoQc4
         94GQinDQ3NhyNgsDmnxhjc2UMvOIhIMydVvXN+NvUeJuNXJI9AI9iIow9K5HGlyIaDeX
         baxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728545; x=1797333345;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Upyzph+nhNRNyHRT4FVibJMVe4WJW8NVZvzrSyXJqVM=;
        b=qBes4mdKtoHbiPhmwW/VimUZHufb29X8iT24BGTsOot44CBfFo+vyzlseJiHNFzhrn
         BPPpzrwkgatS/CtYC6Ti5+xcHa3ri63eu82hVN5tyXUOTi/B7cQtZiI13KnOfZmtk4Nb
         nfHNfuDQw4qurBXHDSzX9YQXT+2pPOvel6gNzqszQ4LTF0Bz5ylNoBngxDlHCRXDYpib
         UsFj4k1to/dokdfWc8H9KZc6aQnPgcl5tSURE1k79zKNce2gFdzp3/DEFTvI3cB4OL2e
         vrDuD6R2G2SNLLc2Z2uicw7RdfgY+HsfvkSm8J+U8myGnv7AHPPbTsmtqj5GEzH3099f
         uR2A==
X-Forwarded-Encrypted: i=1; AL+hErF9AlJ3cBiJjsNiCxgpssbyMJ+lil17eCyKM9vm0fntaaSXpbc+m4vljHcb7fR92R1I3nKKPAM0fEtalkrQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/pxIt/raRTK4N3BwxvLnr+Aw4BUG7LEHDrvHgesFQu7oUJFaE4
	FoLvuEK1rTOy3d+isJHWiCCU4/d0BoapV1grwQnpqJLL9XPPpxpgXSv6sr3coTQN6cZG7W1O+3B
	e9sZBLwppQfXsOGXr9vYrodNdZV2S2E/HKgw64hb5dBbmGZLCQ6X7rDbfXcVwQMjqAIsj
X-Gm-Gg: AZFdTZf4Ay6uERt4038W/hHizVfR+mZg9L//D+wzIdYuUTQ2xY7x7ulbGq95gThjOsv
	b3abkA9MBKAuzIGfu2xu4KWHSC9vknR87X55vioi1IpGsuw1l3hhPk3jP+TZcClRTASn+2VMge2
	SKQyn2G2ujR5kRWbzz/ArBo19GkU9ZJEPKJj+KwDLmRWzCCHAKeu0NngKkgj2VnFoiCYbfRpm6B
	UBmen0J7MWjNSgkR5rqiF9cPmE1TMLAjR0xkZ+8O+5xLhZ6e0rUNkr3cUPI/2ttYvGhtYy3Xcf+
	ZlKBhd9Tim+rYYmI7JORnYMSV6kgPd6SZC7RZ2/zdGp+5TABAqG8phPGWkV1v+kUHaXZXphrLuK
	GSVE68YNZWSC8u6dl7n0hCsPxGnA+TRyqJVXfir/68RrLCSTSk6tW262erA+2
X-Received: by 2002:a05:620a:880e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-94a82e196b7mr2007568185a.49.1796728544942;
        Tue, 08 Dec 2026 03:15:44 -0800 (PST)
X-Received: by 2002:a05:620a:880e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-94a82e196b7mr2007565085a.49.1796728544294;
        Tue, 08 Dec 2026 03:15:44 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm70813515e9.9.2026.12.08.03.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:43 -0800 (PST)
Date: Tue, 8 Dec 2026 13:15:41 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
Message-ID: <mothktnjvw5f5f2cjtu53m2fg6adb6gn2mtedsvnrasmrmy3sb@e2tlhdj2fpwj>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17e6e1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=avuCgv1gdLDoIW46jtoA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: JKGi6siIxEK_HQ_nMS-W2eQZJjNnODMg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwuSEfCZQeY11
 Qeg1iS4i4VqAgWukK6DU0//zEZhH7ORnSZiob5/Zp6OfDv7/u/XEWH+0HpCnNRr1ih7MMm4BOcI
 QwM6Oedg46PjcXjv1c2pG7L2nbZZqjA6sJh7eeiiAaCvtTRjaD2nKlcbvdQA7u+Dm+UwMibbONf
 oF4I9YfFg6sk2y6zmVgfWxsnrxCMTnuB5Z6zurTPn9la3S4FYmhXWyKXHGULmxVdwXMlhXOiAef
 NRlrhSZzwEaNelUhxBbVEzox/tSL7xNsNu8lif++QwUVfGAhOrUSF43LV45Ls3f5HldXZvcWcYJ
 kCbvQbfTBo9NrHKBKZG2DTnc9tZtcE8wOWdILorIYGd59S4ZVUjkLIoM8jHIBOTSxTlXH8+s6MV
 vfGlGtCwvV9MpJOWV71UaejGJctaJtO4cahbXTc9l/aBqhl2Ff3uW4PbmVUxG/eecbRX/6cIwQb
 Aivo40SiINz2668G5Bg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX3LNDHQ3qWtn6
 qU8sh1eiUjUhTzfBUM21XZ7xy1GtXAg96ynJVqaF8YHnhTVu3GHgSSESiN1U583oC4dl3BAWMtr
 HV5YzHOJUKnT5I5JMLz1oxBGm4Ey7zw=
X-Proofpoint-GUID: JKGi6siIxEK_HQ_nMS-W2eQZJjNnODMg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 18:23:57, Wenmeng Liu wrote:
> Add node for the X1P42100 camera subsystem.
> 
> The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
> CAMSS. Compared to X1E80100 it has:
> - 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4
> - 1 x IFE instead of 2
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
