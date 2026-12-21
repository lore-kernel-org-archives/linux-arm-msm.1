Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811589;
	b=ewa+tprJRibEvRVKNFUBf29mmoT7+IxTBW43YvxbjL046EJNqd3Esu1mwXcpMDwgZbcS
	 83cglXj4yT/lvPtCWxZuCnS/TGxBVNGYSjIEXA+pixXgeBzTMNucRk9XM2gXpoGnocJUD
	 TK8OahYqaKaTqukq0TvvYDX7/af0Oxs+b5iQuS0L+a9gi1dp94V2nYI6D2cpuluZIMZG0
	 CiGYbJOFb6KddTQ70woX2GSKIIXxOU4G1TP+KXXtwWdg0KSlHWzNd3eYIbN74S2RGH4R+
	 ReiBhakgwOL9+7r/zhPJPW2KjXRFvHbPgH/XNfxU3qyfx1rU/poc5RI3eEyjPXrqwuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
	b=AdHmtioN+hShuLnpm22/VQvcMdj1SIQKchWIFsusRdLSBTyuZcqBCsCNKgVuIQ8AIW5L
	 tMnXiJ3CMWGWnf7F2HB64SR9GJ3Lvt80KW6+A+HIykRXPR0GYNNQxmqs7xy1W9T/3ZZ5i
	 todrFWN+Icc4nAs6BDky1uE1b0nMuWECXPICQE9nnH5iDwsFAgr/AdJW2OosmiaqR7NA9
	 MUMr+I1vAWsM5oJukIsEQ/WsYIJ0m6oFhA+3z6dm/qcsEseDU1trysQ6Gb8qXJ8m6Gb1k
	 bKB3fYDr90yVk6Jz/ewcPGxtTBFFcQd3M29F1J/FQE4BoMuGpJDTF4Nmmwm93zbh1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsB2aogI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF8B606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF8B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsB2aogI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKLC8Si1040942
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:06:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=a2BJaPYRT2s9TEr7hMywJXm1
	kr+W/Y4VjCKpa/guzQg=; b=UKyYxW4N5btyL/nlOso23LC450djxjvPnLNWFrTm
	wUB9bhsimEhrCLN6/Hm6zrzkAZhlmk3VW/rGp9eL6l4WAIgOPFk0bxfLELY12bgo
	cBZQjsCWzY+Ssq9fAbIEqU9tbo3Nrc9dfATnMO8hIihSQwwg85rYYjDY2Hyn114a
	4X9ckJQRyyk/HApqIEEgAq6FSMI+nkMypWAQIKiImvXPLoHNZzGkU5inx26dTmSR
	PflYuJ1u2nzmboY67kHmiFPUFQoNTlQuCdXM7zZEFCopDAKF9Ngw0fRI9ImHYkNU
	jUNuXERLrfVX9Vpj1peG93VoGMUPq3LyRvPrYpWkt/DJFw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrv8y0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:06:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75f10so135060885a.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797811582; x=1798416382; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=dsB2aogIl26TQWuZ4Pwj9ckhrAys0+oSnaKFNQPgGZoLgQF+DCgtzHESE4NRncOB42
         CRsIdSqE7CwnS3x3tRupYtGUdxJtsRTGXdO80y4+F/+Ej8rlpGGLqDCOqmK8l8nub1PX
         5MHRbVOiW6POqCzKdJDtkvFmT1FoZfSiGbIeR9/B+EFxQGssOYZternDfez+M83At2Ul
         NwVSXfqbJT2hQyBJrvZJ39UugH0zCQB1wsy2ySbtPQQLDPWOx9imcLV7BwXNzLHU0N4X
         1dC9nzQKx2+ge9n0urM0qeyg7GeLwuDy+M4swA+cI6lWEkSvS9dtwNT/iyCnkUbwrdnT
         bFmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811582; x=1798416382;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=Xo4YLotIRzAhm1vSFeTe1d8WsKceDEGw9Us1UslW5IbkpRF/zxZkycxQKAEEaA3NB1
         mX+/64FSBAYNNd0gRlWO+mRaQugYMacHVeGK1DBZVPf99ErUrHMnHwX8jtKaiAOl9zN2
         vQn3bnyHxdBXuZxF/UBq6XM2Hm2iErMb1LjL4QU7HaxIn34zyQr9P5wGgtsSh//yG3wy
         4bZR6A3sHdoE3SSno/4kDzpZUUEHSmBaExX31oZFPWZ5Uu02dbPMDAfI4wGlMUp3W/vT
         S0MCCv0BgpnKu/h2eVZ+lny/s/XZnpacALHymjnzvnafEL8e7VHDMvhfZV2Y+FuP4Nxl
         7PaA==
X-Forwarded-Encrypted: i=1; AL+hErGxfn59tvIeCUUQvQWmmPxdALawfn9Qd8AgmpCXQWG8mE1k1VR7t+xMGcjoV7Omg5+98Fw9M0ZxR6zBtnL8@vger.kernel.org
X-Gm-Message-State: AB4q+uG4VLuhrGPlkVSNqws8v96X/4L8PE/I3rxyu/QNhCF0AvaadiqW
	peAbNGpSOMrayuHPw1wt0BxK5HHJRKFa4t4fnK/4Xfn4YxAmFReTjkrrXtirEAKz7xufe270BVl
	LWS0QMa6vTugoQ0zq/9CdqzDKMLg7udLHG1yQeCBMofV43pGInbXnY674vPViETJIbS92
X-Gm-Gg: AZFdTZdeZIUv53s3vbztuL2j0kbDpKLoSxS/rESv74HCpMqim5laYQv0+bYscgGnvVP
	OaaYzJxpaUkOH3/L54QwfWOnIde3mZ6l2PRM6awq6SNoknLgYSrg+QfVLo/UbfeyDU2z5lCXwDA
	VzseCBgKNXrw0GU+AmJU0LY6iFQVpTWWYk8KyiZjSbH2gBL/AR4Yu3VigjkjYM8s0BFbfeGPt6Q
	rhhe9C28AkBzU9EwB5EnWbU/SY6JNdnmnwBQ0hgkGnGKgDArIhzgDqqTUTPpfZORbAlLkMkbB9x
	FP2wKQNbKsdCCAtgBeEDR2ObrIqT1ED9MPhgo22q+66xHu/DKJOVP0z06LY+T98DjczEZekSkSn
	lO3VOoEXzEjJb8lbx9EgWLZHEwIL77eHi7+Bj/TLuSSnsge6stVTJyiOu+28GM0aYEvhcuywIM+
	YBJkcjV4UEVXtBoaAKblqSe+PLTmgFMa76BCATgHBUYfRQjptDq6I9uJWBPyWIsCQGTJ2YJLff
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917165285a.78.1797811582253;
        Sun, 20 Dec 2026 16:06:22 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917162385a.78.1797811581692;
        Sun, 20 Dec 2026 16:06:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e941sm15398261fa.23.2026.12.20.16.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:06:20 -0800 (PST)
Date: Mon, 21 Dec 2026 02:06:18 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Message-ID: <4nopnh44tqeb4s54vmlfsghm5omzldxc24snswqdywqvq6bnop@66rvxpm6u7ho>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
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
In-Reply-To: <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX5XUA5ooiBptl
 xdddwjM/JWiL4YB/ARCuoi6fdMtuJzHP4373kRhCrpFYsqFjGFKdTdw6HYQdKAVM6EGR2oBGBiQ
 BqU9KpZf68iQWJsp9h3ve48/63bN8p29Y+NULekPQMslk881jDwnmCVf4OC1+B5MgPtWyeIvc0H
 k6oSZmL95IhqbuvCKSJ/tDVMT2DHTswQogDFagmR8kqdJOKPgdl6VKzcWSbauLqfSDNxdyigAR5
 3bkjjCJ6HTQOdbjx3e22s2Gmktc/7b2OcUBRYpP0Cu9yPNkd+MSdNUjfS5SdYOlJ+q5txykcqNr
 TbbtaP7MPQdptYWF7TQRwnwCrYVoaK7dy5jFa0J8VHr4AR/q/UKMpSHKco3j6FZ10BKS9jAflIN
 Js0nerPxMVQT98O64+dECEzIlN2A1J1gmbdPlq+n4ZNTWqevjHX4XfZT9oW3Xv8kWaffIWhVC6A
 BShEST4ATeQJtTFWvqA==
X-Proofpoint-GUID: RFqMxUhDJGr2PQCAi7o-eiUq5LTzfnIc
X-Proofpoint-ORIG-GUID: RFqMxUhDJGr2PQCAi7o-eiUq5LTzfnIc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX44EQ4SA9s5iB
 Mku4YD1hVya8mjCedIdxXt2/bdxr7i0P1JvUnbQW1oMJ7azBiwNhJrYmgd/sc0+Irm0DDkofC9Z
 dCZto/p4rqhdEwTZnFvrBjpnynZF/BQ=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b286d7f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=_9tNHBskTWTUD-rCyrkA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210000

On Sun, Dec 20, 2026 at 12:42:56PM +0000, Mark Brown wrote:
> On Sat, Dec 19, 2026 at 01:11:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> > The CPU and GPU rails of MSM8996, MSM8998 and SDM630/660 are factory
> > characterised, but upstream ignores those fuses. The rails run at
> > board-fixed voltages chosen to be safe for the worst part, or, on
> > MSM8998 and SDM630/660, the CPUs never leave the frequency the
> > bootloader left, because nothing programs the OSM and the CPRh it
> 
> You sent another v16 about 10 minutes before this one?

My machine crashed while sending and I didn't notice that the first part
went to the list. SOrry for the double-spamming.

-- 
With best wishes
Dmitry
