Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251839;
	b=bqelpjNNipLGAgpLNwBm86HkOelzzzXS7HZJZbnq+Ae67qxTNnH05LKGcwJu4c695WuF
	 p0/vvPIBy3Kkb7G96mR+d44MzkOY3UM73CknQWLQin25Hsy1PYK3svB721HAo1EPRqe63
	 L21H/ElvuyRCid0s2uc+fb5txuKPOX7CoUJ9yKpUUcbFKvKP5rKxtLCmp03RLJUFyC0xP
	 hEA8kFYaIGRyk1eWAAJKWfIUqeE3j9jTYq33UMTRrivB8VZGNXB/17+CLixWC2NMl/VB4
	 iTY7men7gVeBsZD4MWf3IOmt0Ttn5rZGW8c1xao9cgmQpR2egzCuKQ90GypgDtsHaZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5s4kcH9OftyTGDQdarolxaChcVbMbp85zV3ORCViu88=;
	b=F8fZkTOvMz0itetv5/hs/eILqgsPFyT1RAfYvKAkduprrC9M4vTTCYg+tjf/gpBSPxyL
	 VD5GFC05o1zWIrp+8SvyVxVpnfFh80eAldsnH+YOqaGlcZLlIyPvqXBkjI8CcovvYkMzX
	 rBfS0oHe2TOsqjEydD5yAshf8u0aKLeU8qnDXJYfzb9yXpYo/3ixUzUZuOl77daRR0ERH
	 WOsh1HjjoSo3RWhcMXQgC3D/FvCwfJ0aPG3xVCSnWlyjcqvAthrUE/oOFkhn56+pOYHXW
	 Xx24i/lQ/+RcOTTqzHYGDoB7ITK8yMAazavAe4ff2a4j4KmyvuS5lWvgHiyTflqlwLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+nkILe5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtrW2yr0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4819E606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4819E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+nkILe5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtrW2yr0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHL3I802716
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5s4kcH9OftyTGDQdarolxaCh
	cVbMbp85zV3ORCViu88=; b=R+nkILe5mr9Xlh6iLoQ3F6//mh8Xd5BOSrOxpKyl
	F6DZ560r2JR/JPM0fKrr3JF0GDR73e+XRBAU7Z8AI6vQWT1TegABm80yqTmB1Ww0
	c6kCQ8GrDOjrUNALSuIe8ie1cSfEM4dwime3sUVUWCWZvjj+qxiISs4jUkCeiSJm
	M1rFSOrEB1RgGEkljXxGgDDmogrVUMXINeyohyUcjDEAkDVBPoS3tZorco9b70Cv
	dwmpSRydb9VZkORVzQUzQo3oa3plwaH58c8dqzvXXYmdZqHvn/N5jsXiOGAAPFwY
	IHGAJF4ghIYiU+PlvqBRgwmHnijJJod4HTl0mU9TsAnLOw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgvhw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:17 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc37ee6562so495298137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251836; x=1797856636; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5s4kcH9OftyTGDQdarolxaChcVbMbp85zV3ORCViu88=;
        b=WtrW2yr0LWQHOrOjAiJHMlY03QlwNbPH17I/bXsNpryxtD7Gx+hVWR0ZG+FE3cKLzB
         59esMMhqWku6ub1Nr1T1o4bnMznxdvduKi4uoQqCUemi9jlau/b9GqzogY65uTR73/PN
         t55NTwECjQGYNMOkULHIrjtd08SmpAPW8dByrcVXKSXl0ZGDcTNkhr+JTAWXookJWEFZ
         fpdXQ8+MJYFepcfKSzLs1vuDUf0KMnbtr9eILWlQkpZARSqNUcCEH/BVtPGYnxz9CDNc
         x4UxckYddv5jywX3L/AulJA6q74SfuGW/iXyEPunbDddq5MIf7Qh/xtE4Jo6306iPtQG
         /LCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251836; x=1797856636;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5s4kcH9OftyTGDQdarolxaChcVbMbp85zV3ORCViu88=;
        b=Zl8nU9Jg4T3yCdn8NfTpqnS4tpg1RSOUz3iMuewXmvMfQOczkFGu9yZlRprFqWTetB
         paHlz4MpW6bLT3KDrL8v39mbTJplZzRMZpUzPIO5/4amw8emL17ScHmSIqRblsFM4D8Y
         gZvdGaDX/4IfjOwBcGM7iGFL/p16o+JuEz92PGnOffXlmjqU8bIgVmCadHXPtTEjxdQw
         WpfXfPLvYlugoyh/beENtmeKxhhE7M5uSRyYzbG2M1U6+2gjibK0+0yqSWR99D0Q+adX
         XC/WcmdNL0wI3FPiY37Rw1IU+z3KAkkxl87j/cCGbEiAiW1kmlOHGuAKeVohrxuzLLO5
         veLw==
X-Forwarded-Encrypted: i=1; AL+hErFlu4s/eqG6jpNk3ztl2VeMDM6S6m9G4d/C62bu7ZsVoP00JMmD0f6peVU9v3NXxvSjPZyr3qszUmfns4OD@vger.kernel.org
X-Gm-Message-State: AB4q+uEN2Xik4Nik4Dvg8LTuI09b8s8tnMuzsUGlJm56aX0mr/96xll6
	eXtcxKA0I3wKsZDVHYLi7cvtmJDMK52LcMcCBHk4aownpm7RjGVtcfNbm+YCiqfacqfiiobcwqY
	qp2O3d9e7nqA8hLMun/S11t3mLlJ/eet9OZs3/lQXxstWVp3cZcpdolClUw0BzDvWnIfW6rSGCw
	2u
X-Gm-Gg: AZFdTZciI+5Vm9XtsA7sbpYRDB16WH7vAnb6eMF1gmHYAESkoHmtqgvyN2//mO9+D51
	Pyz5OqjAH2D0n429eNxZwJCYQl9H2NFAzZIA0fpVhLuNeTauhgZiCH99aZSw1AhwdNdQOUCIDs6
	L/HujFL+l/UGi8LH3B7bJwppe1Rk1Y4QAaYmd37Y8zd3Zope6mStnfz51+p67qKpTMhnf4m5YiV
	CFNAmhzjcwwtb7VOL7pcPEQBwXcFN7DRRkY/z2qXkOhFGN/TGP82VpDZwMrx0hc5S1ohr9MCshb
	HY4QHmnW3WuwMY3uHW1OzSIjn4AOacv+dfE29/qRxvP5hK3qOA3eSYWZvupw73kZe3YGJ07a1Y7
	zYn+rJu8/iiFL4r/XKVcPcZI+8UjIeyJ3FOMfxzVNgkEd5qPQL0acQu0S6c7HH3kyQYc2QsKQ
X-Received: by 2002:a05:6102:689a:b0:7db:4498:3ee8 with SMTP id ada2fe7eead31-7db8df1f5ddmr2890988137.6.1797251836263;
        Mon, 14 Dec 2026 04:37:16 -0800 (PST)
X-Received: by 2002:a05:6102:689a:b0:7db:4498:3ee8 with SMTP id ada2fe7eead31-7db8df1f5ddmr2890977137.6.1797251835557;
        Mon, 14 Dec 2026 04:37:15 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261738sm10209097f8f.52.2026.12.14.04.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:37:14 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:13 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/14] arm64: dts: qcom: maili: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <3b6onvw7wacjrmpkgde76nyrbrffefwdlqay7gq4b73cqs7xvi@4jovvd54h7rq>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX2auXxHH80dXU
 y4L8AwkG2zOoA7pMQeNIsb8hknsZa2RbwchCQ3O2Mrifg8BgNzvgXULWNxyIm+CyGDUNe7qCka2
 eENkCMMc+c1jA9CUETdw18hDXMTYAG+aiGSJ9PpRMsSCLeiE8TGM1ZAL2jo0N3DjQoyqZX8p0LR
 ci7qAhwcHuoZNa3u956gV+tpx9O2pDZZizKWYG/06CiaLzC/8ratMRWk1NVyOwtRn+3IsVu+Pgt
 /Orn1E2LSdySM6NMBOmUa5NMBZWM+BIYLL0EuZK6BQIhLmbs/FxHJyf0UnaNlLWuJkNVXpL6i1g
 NldXES0SQuUoAyu6eH/A7Ul6icWdO6Z313L5Ea03nk0i+M1pr62MXgWT3toCubZnbo5c1Ez/2xn
 KRBIZ8N2nwOCtI2w+MSH6T97lzRVTiLqTuhpI9D0pEsR3V4p62C9tqTLhb4/RajDRnSRIsrnMZo
 4p2ciU36v4MTzp+DoPQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fe2fd cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: sgUWKdF1ARrn2Fbou2Q9Opx7SWoMBJue
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX7hXhtAlrrnPz
 mPhn37VTL7R9A28zMF+WBKkjIlARHEEHLxwUuQ2HKheMMkAhUZl8FQOV3Qn5bY7hUvGhsqm/Wpi
 Qw5tXFGajPmaK3wzBccK6hzEABD4FzY=
X-Proofpoint-GUID: sgUWKdF1ARrn2Fbou2Q9Opx7SWoMBJue
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:35, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
