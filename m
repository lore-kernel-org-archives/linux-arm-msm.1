Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292968;
	b=k9IcuhZ9ttL/epFPGcwBibKGGBsv3AYi4wC8SwjKN4U2SFQg6zEM2zEhVfKCbb76xwtN
	 aXd+BrcqJO2QnUwnq41EU2Ysc2ZK4g9Tl9WBrJvjfhat2YzUqxGEPm7dYP0Nq9yMaY4Ph
	 G1CsLLJmQqw40qgOi26EXiGoudvTh8EVSMoPiR+3RpKbUJT9SBXIMy7VDLvBi3Q1Ei0K6
	 EXaTvYQuwMFGLU+OYhpyM4kffC2ioIK4EP28CRPbt8USNxnxVv+D568GH/hkaNr6pPRjW
	 prj6h3tEzdrsi4/xDTYJrfL4gsP4824t82LeFzjOqngi8IoCPuVFoOI/vgZYBs66dHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YXup39edkCZI4ymHuNMvC/6B8KSf3caiaOiEpXWV6T4=;
	b=oaej8eTpnmb/imewq27TfTyfkTj11Ro46Zi4kpYlZsEJENR089G+fPzi+IACABZytfMK
	 IvBkI3DmY37UxPetRu3RWPh1YxVFGLmWRP+8L6JJOP4pSAcpQ8MVonTtcLl1GPXLSsRKS
	 FA7cpX1VgZN5PAe9NwemlCWhhXutBAn37IW6YN5sSvuaox76hk84hmV0PyGytzbf6K/Rp
	 3MLkS4F8CXsmcjaLDNEhoBABgXkNO3vI81p3QM8PdjUCC8FuJ/H71+25nHDD7n7lDt6Qn
	 t9ahD6oDm+KstF9nNXvQ9zADTHlV09JrORt/pz8vDVnEHpjTsjCw6c/iJW3IzoALDUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Cr/xo/UT";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bz6mKhLr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE39B606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE39B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cr/xo/UT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bz6mKhLr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD730x2331868
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YXup39edkCZI4ymHuNMvC/6B
	8KSf3caiaOiEpXWV6T4=; b=Cr/xo/UTL+kXvvFldscwWPcYv4Co4rdBmHBcm5Ui
	zDuNWqkl2LUnh58yiKF1CO02uU4KDR8sPSBn2mfXHIRLib4t0Y83RfzNgXF5IhqW
	Kj7xJf4uI3gb1gNlife63O30JOhtkfh6McxAnE0s+NJnSLEKE/UHhajQvXmo9AZi
	z3NW2dQwA3MPdP5q17/TElsaXQ/RoIRHPc6LkxwW9R3yjYH0vuzPBcgw9f+Ti/qX
	wzFYpPCHY2njfI2NZgd/8p17+8P4sJjJ9b2E56QPiZ1hSaCjTukfMJXiD0pUeswJ
	rSNuRnUHi7zgbBFA86wMCs63agWinYvUPfCM8oo17JDPNg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39f8wvw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:49:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9538d0fc59aso850149185a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 05:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798292966; x=1798897766; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YXup39edkCZI4ymHuNMvC/6B8KSf3caiaOiEpXWV6T4=;
        b=bz6mKhLrBrieIRrw3gdGejALBgAswrrs7Hx0lqVSNud5glxzSFG5yxlzCLeqmOWatk
         mFDNn9WuFCFWiD7br5NG602UMHlhcG+PQUy0R+OatsBdlyyGQpL77+UGv57PJXG/d6j1
         8v9k5QvaLLzL3GKWKnb+wgvh+5hUJBH1l17JhRvdH7upG2zboeYk+cbMY9MYrzb+PdPQ
         h1DPa5VRyF2j02gOxgNM+kqyQ/1AEozpRaVp7ePatTWgfNwJMekEm1RK0eTj64qNbMx7
         h30c6tVnBRUHcl0mYdMwD9LtZKW4A51r6r1xq5O7tE1OIIvohcXTL8UHk4hjOeqXkX3u
         rPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292966; x=1798897766;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YXup39edkCZI4ymHuNMvC/6B8KSf3caiaOiEpXWV6T4=;
        b=vD6xNesAbF6j4oQDzRQLurGg8cL5kWZWAe4a6JxGdYqZMH3pCenWuf2GoiytBYio4z
         Hdt2K0+N/hdZfXAcZ5Yh+6Wnl0BCJo32BonWwwdJdljnxsonST5w7xHH3pRaAWZj3H1S
         KhEOZodHQunMGmf+go4HtH3fPS4eVL06dbu3csglLsywsIx1LIBHnsemOyzZgyoqElfY
         MyhJXbuR6QUJ4dyyX20gPz6J3wANZs1kpdh+thvbQL2nZJig64WsA+rzpNhs7bAvVdUW
         tw0quYEMZtn2d5FV3nHEdzq0FHDvSAuXSuNo+MXkPnN15N0isxGrTC0Wm7se+p2tyXjj
         DX4Q==
X-Forwarded-Encrypted: i=1; AL+hErGap4+r6UlBFNLDPOUqgStcExnt5qWBSBCLEwM3xxN8nZDXsFpT7kijlCfyQ72+RqKKO0F5eJefj7Bz18vg@vger.kernel.org
X-Gm-Message-State: AB4q+uHju1t8zi1vLkBraDKbYGmbRJT62e/PRGDXquc3useh1qQnXqhC
	ablik1HAQ24TWd+1TUp1AB9WXSLSfsPPFEMTxmqW/3UNvI1Mzk1J4MUAU+BwEJ8D+Uu7r9gfyKk
	O89oWH/cBEgkicrqeCfufIknbzcG7q5B/Kxvbijror8ZezrjqQkQYLjjOFJgT4WUYe6Rs
X-Gm-Gg: AZFdTZfDA9wH4sxkwyul1HkD18pcFo6rspRvz8rq14NQKdZThDSBCJ0szeA9Mx6GNMa
	zy4k+26QvS7f3m8lV/uC7yUhugjWHTG0knPNDTlE6RlrQd7QImND+wmLcXcTBncKRos7oJrFQK/
	U2jGANy+U7GZA0YTMgHUOfLJ9tOqJGVoKBW5O+HypM7rET1kPaigEoVAwLRH8/znDQ1pVHhlyym
	cXZSW/l/R9NqOkKih3m/VFMuW1Sma/OQFyOWIUdLqCTwf7r6kmhLI3m+Uh+X6lCGp0pj6C6KRW4
	/2DecOzlO8ru4+311fyi+OcsJ185Qu1UFZlTm/81Qqg95VPIk7uEIcx3buFXwCNBl34d2yD3Hl6
	7ovuK/NOHLiRWO7YczmVxUNKClTtX3el7M2kMxU/ddn+4szEaElPSct3wXkLVoYZVHtPMkrlWiU
	Lkm+otrhrTLBLZ1znr4k97Ks7CGYx1P3s5nrRscjqFg+BaxWhxvdtQhHCZQrl23ujGmVhHHwLI
X-Received: by 2002:a05:620a:3183:b0:94b:880:1cb3 with SMTP id af79cd13be357-9562bd1d74dmr2641396485a.46.1798292965877;
        Sat, 26 Dec 2026 05:49:25 -0800 (PST)
X-Received: by 2002:a05:620a:3183:b0:94b:880:1cb3 with SMTP id af79cd13be357-9562bd1d74dmr2641393285a.46.1798292965382;
        Sat, 26 Dec 2026 05:49:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm899120e87.53.2026.12.26.05.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:49:24 -0800 (PST)
Date: Sat, 26 Dec 2026 15:49:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: 26rote@gmail.com, Laurent.pinchart@ideasonboard.com, airlied@gmail.com,
        andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org,
        jernej.skrabec@gmail.com, jonas@kwiboo.se,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        luca.ceresoli@bootlin.com, lumag@kernel.org,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        neil.armstrong@linaro.org, rfoss@kernel.org, simona@ffwll.ch,
        tzimmermann@suse.de, yongxing.mou@oss.qualcomm.com
Subject: Re: [PATCH] drm/bridge: aux-hpd-bridge: replay last HPD status on
 hpd_enable
Message-ID: <q6bmhl3hk6ipvshtwpahu26v3x6elpetcmxim3h47w5ruxzmcl@j7yrorftwwq6>
References: <20261129232930.353-1-26rote@gmail.com>
 <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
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
In-Reply-To: <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
X-Proofpoint-GUID: DFt-v-KcAU2NUP_e3mL4uJxRGQF3gMw2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfX29tOJo6Gc0Ve
 2rLlNe4MpWtfk9s6LDLyS+mkGN33l/SuOLEh1VpSdJKf7+oW3pLZcFyjEuut2NJdF4IA4mGSR0u
 XGcSdotX80ioyDpGNdqWXrtoPH0qkm2MPHoqinpOpXwa80NCuywfJQog8/Kaf60MsjMfsLs+/rR
 tWCP2V6jRP/c4sy75v7Ya7OI4rCOCmMaLxhmBiKjTJ/kf97BMfAOyyAHrO3qVacttzN1c9q5xLN
 ySxjPTIXm25zgID4ehw86FhQ9zR9TDoOBvi5k6+DsJfJ9R2HDzYxQeMQPamykQpzjzO9sBR8t8k
 CYjzGX0bzFMF+OR7yR8qGUJnlQerjXzWdEQqD0bWjTC3wfHCueTt7cnCFUrfy2XXWEaGiWlh6YX
 0TVI3ONtqojqg4e85otPCOMFlEgrYryh2jrov49zTHjN3sM7hBiNYjb4vHnTZTwEgQoDKV+OmUP
 0EwjxOBP8KCO9fM5IZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfX+UljN0AP1iAf
 RKvPCBf8X3Dp3lWlm2KQ1O0FDTJB071S6hon+iX+zUqWU4Ik6g6nT5TIdr9II6TgYPx+ukIViR3
 G369g2M4xCEUA7Bv45S5wef9gmvWmTc=
X-Proofpoint-ORIG-GUID: DFt-v-KcAU2NUP_e3mL4uJxRGQF3gMw2
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b2fc5e6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fYkAxYkqnh1IWBWJHFkA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260054

On Sat, Dec 26, 2026 at 12:59:53AM +0100, Gianfranco Mariotti wrote:
> Hi Yongxing, Joonhoe,
> 
> We ran into the same issue on a QCS6490 board when cold-booting with a
> USB-C DisplayPort monitor already plugged in.
> 
> One thing we noticed while testing a fix locally is that caching
> last_status in struct drm_aux_hpd_bridge_data still leaves a window
> where the initial event can be lost. Because drm_aux_hpd_bridge_data is
> only allocated in drm_aux_hpd_bridge_probe(), if pmic_glink_altmode
> fires drm_aux_hpd_bridge_notify() before the aux_hpd_bridge driver
> probes, auxiliary_get_drvdata(adev) is still NULL and the notification
> is dropped on the early return.

This is a better solution and it might work, however I suppose that [1]
should be a long-term better solution. With it in place the HPD is
signalled when all the subsystems agree upon the USB-C link state and
the negotiated AltMode. Would you be able to check if that series fixes
the issue or if this patch is still necessary?

[1] https://lore.kernel.org/all/20261215-sc8180-pmic-glink-v1-0-09b35217f99d@oss.qualcomm.com/

> Putting the cached status and lock in a small wrapper around struct
> auxiliary_device (allocated in devm_drm_dp_hpd_bridge_alloc()) avoids
> that and also gives a single mutex to serialize notify against the
> replay work and hpd_disable.
> 
> Yongxing, are you still planning to send a v2? If you don't have time at
> the moment, I'd be happy to send a v2 with your Co-developed-by.

-- 
With best wishes
Dmitry
