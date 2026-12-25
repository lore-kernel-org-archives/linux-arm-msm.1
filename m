Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165621;
	b=XKNZr/1uAqZVAwaB8/4kjG+dplccxDwcKN++y4zvqXyHuAsAEl6HFPN8dmIi1vwVNVQE
	 48uueUEp62cwJFUOY+bKeiQHAScANYbmM4m8kirEUswvqFr7mF2BNNnFdUyqxV+k5hJHG
	 Vb8wuNgl/SeirDJiMM/NRITHxXVB7+hRW503Q3qhkJcn/rI/RnF4Fk3B9df/3W6DWyuj0
	 KzoGRE7NiT2Ol1oHUgjuAfkuWNeY+yS3T4qbQM+RKhZI+aQaMiMUIi0cDG22YuOFfsDki
	 fm7mfOHnrH/+AHsAMzTFAK8eAU+WEbcaduwJ46DdWABzhgaiEC0OyoUqZz289KDAnZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165621;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TnAIj9+nJlqkZEHKulXkv2grSkUjzBz+v9wjcUeJL44=;
	b=OCzjKjeLFFaOqCeglhGtrfazWHp2RpD5MMXuuusWYZfcYcwqts6B63mO8dnBBGqZe0Nu
	 VtKZ+xPniNT8abJB02Da3+mbvi/8noDfyufkyDgHrJtxLtNXkU3msSS2mQQrP9nS2utjw
	 nMUO2hAbJwTRUoeoef5W4djRFML4TtGLPk6ocaCCxPzWaet1uBv8rq7J74x/5sLxoWAd9
	 8kh3lxe6t8dXbhr5Nvksb4R3yvQdt9rEm9UhwtoXt/ZqAMKXw2AC2G15kPkozH4iak1A5
	 gf2jXW5VVFxaHYGGpS3QY1+syU0D5m5qzxWAmeoaOc0q4UOGeJKcsgDtPhgyNR4Zm7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbR912jq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVKsdy3u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC964606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC964606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbR912jq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVKsdy3u
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0QvUQ3254145
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:26:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TnAIj9+nJlqkZEHKulXkv2gr
	SkUjzBz+v9wjcUeJL44=; b=SbR912jqu/YeqCL6TEgsXqh48aW9w49eRuecC8mM
	RTk5PaD953d582ExJ1YEfidr8XI3K82q3QpKGB3rBr3xIERO8E2L1KatF4pP23jZ
	Uo9jrtBtDIShaBeftTODMPisFs/GF5Vw1CR4fS37OG66T3JaliX6+9Dj1xMmaX2O
	ec+0yAG/TVxAf0bmzcjZWiVFalRT/CsfA3tCiRkGfQyc/9hM8k1Si1aA/Td40RUZ
	s4ZwI7pL7GH6rnu9PJzUEOmjAD3bh8Q16qVfL4nEEn21G6CanDKcGZdX3CI5RbaY
	a6G9Jn8hTOYtQMG++CFdYQZxDBFGuBSLxMAjpjA+8TcJKg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278a2v3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:26:54 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b608b74904so3335945c88.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 18:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798165614; x=1798770414; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TnAIj9+nJlqkZEHKulXkv2grSkUjzBz+v9wjcUeJL44=;
        b=gVKsdy3uVz6yNb3THZcqzgtyRiB16rKaDo3aSz8oicbbT5twZH0VKDhtxeCqGdf2NZ
         ooh4HHG4prnx98Cii0cXBUs1NCKvZ/qIOfpzGUT4CPWCSWbBBNGmIEVjxP0iYRMS7TeX
         JCLRwKvH2Ogdzoy6pqzt2yiaBQ9NWqRIgMSM3FMkhwtlT4woOEA9YfpTx5VtwNOaTyx6
         6K+vVrJKvRj1/XhKvHDTO5R7VuY/Zm9tovGlCHJ12QhuU7Y6Vl/cfa9lyMENd0O93VYY
         m/ln3jkbcR8simKc18NuBlNgoM3RVZjZLCZRxuVmFqquNPFlRQteijX6xZ6GlhpKJXU2
         k4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165614; x=1798770414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnAIj9+nJlqkZEHKulXkv2grSkUjzBz+v9wjcUeJL44=;
        b=AhPjL+ql0McmwtDecvoTZ11xJi6lp2DiQRz/MrsJOWKY3s0spQISU3isvJXX46IqCT
         s1mX7Uyh+w37Hu9dr5yz1AaRvtuLYmasmPUK0wHO2Eq5Lu7pK5fNlQmK6HXJhfZq5cNw
         BmL/OcxoBQm9yVlKrjs7HidXSwdanK84i3hXkDiX5H3iXR3Ikkp+PbZtnb4EzkfHBOk3
         CWhAOV5E9x5lC+CBAZObq8+SC39lf+ETPEWv5+x6/2u0XdoLCeVgU9aQeePqhvVd0lNl
         SXU6CFGLmpf44eaVUFtD8WfbfImqy9q367weLv8t/AthLtJvfB6N0MtMoM/SuuBd8sb0
         kBMg==
X-Forwarded-Encrypted: i=1; AL+hErGs2JLqAaZ8zP6tqWn0JN1MmIaN9jdLjfMpgaz7BSo4z/SLhN9aILBumi4COSwCwIx8xIf8E7F+iukJaph/@vger.kernel.org
X-Gm-Message-State: AB4q+uGyBp5Ug89eYyisszFQafW+sg9G0vkIEkRUXUaN1PDhtpDKT0kE
	S6CXMWpC36ic7I+EtQuwTv5UKPdMlkmTA6Iv40S+jgHTRn88IXOTnlILgaKdS40eZ/U5wrX+jri
	O6PhzARwdXFOBH39I5IQRNw/7710TPI4UWCwmmENStYfi3GZIqUN1O9Mgs9mk9bVkoNte
X-Gm-Gg: AZFdTZdWTvJgQg2wz2w4eUYKn23c57udCUrgxFvrQo7NDxTu4LvKdlSK9BM0+0EaSol
	L0xjjMiRey3otQLgbALa2IIa6ragTd/gmuqQcWXmtYIEdwl0O0YCM3/Kq1Rfa1XBHw9tnPiIwJE
	ruJ1YQSlvns7yh1VgbV6foA5KoYsfqEwHQOL3y/hMs3bIkdXOElqJJOfVQz0W7211r0iDIs0sYl
	NEoufQ3Ex/hemwC1bBJ4Kao4Rz//Tt2/ajKfWwVDD9rMueM4eG8FxZRCiyKz5pa5UPEHRkHitbJ
	+VqYT0Eiglc7tljIPqyiIz0EtjF1XN7Lh0nye8xV7Sbujp6f5pMmAKazI6mFwlKOrKSMCyxcn84
	NerBtIH6jb21W0prFDtdlZlEeBII6GSY291zJdN3i/1zstr1c84DGbYyUc2gVnPEj/P95zZI06I
	2CXPPjMvi1QLOvvWtvW92/zfbHhA==
X-Received: by 2002:a05:701b:4184:10b0:1b5:c353:7f00 with SMTP id a92af1059eb24-1c9b7db1095mr9834382c88.20.1798165613585;
        Thu, 24 Dec 2026 18:26:53 -0800 (PST)
X-Received: by 2002:a05:701b:4184:10b0:1b5:c353:7f00 with SMTP id a92af1059eb24-1c9b7db1095mr9834371c88.20.1798165613035;
        Thu, 24 Dec 2026 18:26:53 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm54319781c88.1.2026.12.24.18.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:26:52 -0800 (PST)
Date: Fri, 25 Dec 2026 10:26:46 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Jakub Kicinski <kuba@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ay3UZn4qcKo7HBT2@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
 <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>
 <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
 <ay02eYwrnjBnZimV@QCOM-aGQu4IUr3Y>
 <2212ad09-a0ef-4c31-9cde-2b57a8043482@lunn.ch>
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
In-Reply-To: <2212ad09-a0ef-4c31-9cde-2b57a8043482@lunn.ch>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX0+WXZiP3cF6E
 6ksQtHLVsYn8WlnAAoqmiB3nHl+YZxsGAZIbrNu+fb87d48rbYszQgV69JZDDdx7zKtB8moL/7i
 UFSjBj7h6AjzuN1EfUw0RRMY48P+MHnmbaqP7sSGttu3Ep1kSTxR7cJ9+gqs/ozas1cBFWzl2Uz
 qASt0QiXyt27JvtQa8cRQZ/UOH3N0IRh5yMmED3u29a6NEmQHy4IwV86q1KjXVsLypNXrxONWm/
 bUtKsiCGtQO++uCqYjBE4qWXWuPxNIVsYyqLoJWfmAGo0xOdpXgifudbZXK/tqQFwtQ6f9vfBJV
 dUGl3JWiYj65KkpDSLsK+g/tsc7AKmm+xJ4x8cQAz+UVLBOve9A260bcjuMK1gKGJ2uv5DAi8jG
 TO+mZ2fSYyoAhkIyTIlhY0GEZzmNc7ddHtlPTFr7RWny5A4YXnhgV0bEk239ESSSp21XM/nONS2
 j1B5QtBnfj7qUtk9Qfw==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2dd46e cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=3L59odn948ILZjuWtkkA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX3JjZHnKrU5Xc
 Oh2x6eB6nzJCeI2uQNj8cD26kSfQwm3a36yaZVT/9zPCNStk63kx3r3y49Li/DUSFWnB7lleBP3
 CBeQVV33etyClE3o95I+OxYoEEwTmjQ=
X-Proofpoint-ORIG-GUID: gsQsrDXCkp1EWl0kEEtCPMJ0JW-1-olx
X-Proofpoint-GUID: gsQsrDXCkp1EWl0kEEtCPMJ0JW-1-olx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250009

On Thu, Dec 24, 2026 at 04:51:26PM +0100, Andrew Lunn wrote:
> > Do you want that changed? If so, I can add a patch clearing
> > 1000baseT_Half in aqr115c_get_features() to v2.
> 
> Ideally, the PHY should indicate what it can actually do. Either by
> reading capability registers, or using the correct hard coded link
> modes.

Agreed. For AQR113C, this patch reads the capability registers.

For the PHYs using aqr115c_get_features() / aqr111_get_features(),
I don't know whether 1000BASE-T half duplex is supported. The datasheet
I have doesn't say. I don't have any of those PHYs to test. I'll leave
those as they are, unless someone with the hardware or the register
documentation can confirm.

Shawn
