Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997460;
	b=YaFFCvGf3G9h/mpgWPjiCo4hL4JqBh35cgwcC8HKxpb6H9usq9ME2v/oIey6sfyA7k3z
	 p2SocASI6ly0awr+fYfnhS1e9xHr0+SwPWBxqqIQPkMTbqwW2HaZA+NClUM7Ks4xa0ie+
	 IxWlbFVEJrlydzyVAcSKXJ3ZXDHy0Ghh7hc26S/HIQ5QUoQWW2vf175c5zwnVveW9fyke
	 7B3YUrVLENgsrbKi3q4G8wqMGZ+OcE6cAxsF80ZYzbvAPpjP0it3S4uokc/Eaatd6dy/V
	 zBGHq7K/ra8CJTciV75dSKWG0HzP8U7UgQUTr5GkWGuJUnmI+tWKnhPQSK0Hx1Hly0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dd4iAQ+fUxo29qxVo2yCyYQpMRRMELZBwthaBW61Imw=;
	b=KumHpHsAszpwGdgEuXPguKR+RPXAVmpfzR/tYdfGd8SOg2QjE8wKNEk8h/mMRPToCMPz
	 dElJIlyvuWwyLEah3UzhCTKyhWQMACQuDDnQFmqZX/X6aOOq9673Q4/DGhG2/h7Qub01a
	 CSu9+upotv3P+3uoZte2AfXPOTpqv7aIokAzAjgqycaCRIdfH/mufuuyjGQu5WJRZgwgG
	 RM9FSEYkvHIEvhk4ILBD4RAnlWbSOZeOBgAyUyD1CKpLtPbzKIpjZOkMDHoWGtplfG/lx
	 bZKifF8zUEKjEq6uVsGGHQ5eQvU8PC101TLEGyDX1TclEQDKBiVeeRqW9hzf6Y96Cgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejoumA5f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TE+XWOlD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C20B606A338
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C20B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejoumA5f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TE+XWOlD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5CD1483843
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dd4iAQ+fUxo
	29qxVo2yCyYQpMRRMELZBwthaBW61Imw=; b=ejoumA5f50oSLOUZvICvvxSXERe
	jKj/5+RcoawhdLLw9YQWmbJmnns5izMx4txTCYln3CS/jZ/5fmmALp9RP+ZzmQvQ
	UtWCsZ3r7+YQ9xctIeCYSkV9U8IDo5xqBFjaoBqGqcaAEYBM/NDpDFTTRO+eVI+W
	Lhjt446hy8di6ekrwuRKmyWE2DWWaZ7ehp4QCS41cG/kDqXgajVxGn4nCWbhJXet
	feV1o+s91HqC5gJs5vlZ1GMU14TsjC4SJtaBFYP4JQwaSvC1v3v1XiYewtlJjc5R
	H8hIJkOTMPXT+WVd0pcuNW8jXn2IaE4erVNKkzDWHzoo+rFnKmv4WNaJ5iw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhh4u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:39 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17334f36fso9918215ad.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997458; x=1797602258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dd4iAQ+fUxo29qxVo2yCyYQpMRRMELZBwthaBW61Imw=;
        b=TE+XWOlDxgwHdeMCDH+etRhF9UO3b8R8+0BnwHHGnSMHfCSeGhrHqqJnVhgS7HIbYe
         EjUBJlR4DZsH53mgl4Mu4OjlCalXeHPdA292cfu+Ox9T+WV5GDHGX8bKSE4UXL2+vCXd
         CpReHCD1MckOB3j+CrHeSz3vASP+iIuxRIDQRprXUWC5E2lGzoQoD8RPokOgCq7XNBEt
         qpuIghTN4siUTma9PwkOt2CePmzhrA26mIF/gGwRlFSB3x2Z2x2GT80AzyF9HYC4ZPoR
         M59DyNXiQs5xXWLccnjiuyix3AIOQiguiDRRRtfwOyM/G5Pryw43wEBGz5ksEO+WCqWd
         y2sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997458; x=1797602258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dd4iAQ+fUxo29qxVo2yCyYQpMRRMELZBwthaBW61Imw=;
        b=vawPBUPpmlrw3HohbrKexQgiCBjeVCubbCgY5i9IvR4jgvEx24KJ6j1YyvbHJg/VS4
         iL/f79F5OP6JQYlBWsrLYR2TD8bQwdu+DoQ/fbefiiO1L9SyjA3ZqJA4YZVB5g5QQmPG
         qH+6gXqUxxOLyKKZa0mGGnTo3/Aj+kyET8gx+TuIKtPibYoPax7qdwwqqTbuxIxDnuhT
         ABWev7NXmz9i+fi7/vF2n65FmngYbb16kV0FsSGEgWPxss6M6p+bkuEr1LENWX5mIvXS
         OA7xs66VxLVwXj1ISUN7J8tjLwXvfbQkK2TmQ36BduErNswnSpqoiek18Ktzhxso+dNS
         omdQ==
X-Forwarded-Encrypted: i=1; AL+hErFY1BQ+UnhqtehDLWrqeqy5ZxnzWUpVpuE0tt6iiXbTIfFQLwWhln/9PKVcJGdVgOMaNnOW90nzgbJL5TcO@vger.kernel.org
X-Gm-Message-State: AB4q+uEvaU7NOs8I5634ilKMZgB+KoEQktw4yh0DrCXIynPEJ3WZS3VQ
	q20TSUbGp34AiaK1LsO0yTgXG9tyEbyECu5yucxDiUOWKL3n7xFK6ReMT1TY0aH97A4w6cXwxGa
	0/8FmASpakPtv02DLhvywVPMvN3AZxbroO7ewL+8+3YbHptdEifA8of+KLchnwW+0yO6hn8uz+J
	vS
X-Gm-Gg: AZFdTZfQqq50lP8jCjdOqOazsU7X0tMQuOE8j37yrahSNdYYhyyPrQ0U1QtTZCfXPAU
	3i6o4gUHZbhf5VS92w6TADRdb4a+HPyp6Lh4q89+wnzXBlnCFds8tBmiKMWiEi2Uyo+gjHv6XCG
	GWkgQclb+pQa0/oZJoOJJzSIAGEKzeBtdvJSjbFia/egEjgDwk5MhJERsFRwpp2NIyhudg70anY
	MdTnrkCbC+PmANQr3AUJ2fB9gGMf3QKTjtTy3GxiGEWwR3sIk1V7J3J2CaLLhkP1iKfNcitSQqo
	+D5TrkNlQfG5wf88BLVx5u6ucV44yeWZEfPag/T2wzvoAdJwDOiDidSIPmBf3F49zsuIiZyHmtL
	eqlesonzMAzP1G2knOKEKPf2PBV/OlfT+qZAcFh61lknyVMy6PewAQ1cHoowQffINYE7ny838nu
	ze5ENxsSvmOUcgx5Hl5nmHSGZPvbM/EsoIlq0ChOZ6NzMrMpDqptqAW6dY
X-Received: by 2002:a17:902:fc85:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f47b8fc7a6mr25405005ad.32.1796997457711;
        Fri, 11 Dec 2026 05:57:37 -0800 (PST)
X-Received: by 2002:a17:902:fc85:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f47b8fc7a6mr25404755ad.32.1796997457179;
        Fri, 11 Dec 2026 05:57:37 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b720asm19461945ad.72.2026.12.11.05.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:36 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
Date: Fri, 11 Dec 2026 19:27:29 +0530
Message-ID: <20261211135729.1188667-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-defiant-brawny-spider-beb36c@quoll>
References: <d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com> <20261210-defiant-brawny-spider-beb36c@quoll>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 6FcQAjCbrMHM_NHp-rSck5vG3aGTG7Iq
X-Proofpoint-ORIG-GUID: 6FcQAjCbrMHM_NHp-rSck5vG3aGTG7Iq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXxQEnet1y+K0H
 xUC4qp4KUSEywScskRa2v4x0DB8X46enkCjatzXTiTpcqFFaaZY+1VWmULNvT0HQCoA1l4YvFUz
 CwTojcKlqh/3luDJyiT/liAJv/qIwn9mcrmWNMkEWQFFzszwsBEBBhZbqa+OrUX2gRlnFHdkcFL
 HjWNrvwl/idj+AfBuwVPb8oCl2IUSNmB1eYdrfByStjA3dV5PKqyHTYV1ve2YksTDKKXAKry+9K
 IVRjJc2/facuZhLW9Rp+S5C/v24PGi3w+xnqt2FNiN9Bi6ddooBkDyqFs3pmLrbSbg4XBm57xeX
 LiTt5kwOvkFqwdsaCqh8wnWQXuvvfB8KPTYzZTtHVzYPAahumumo3CD+QMDpTGNFv41uoVTxVJH
 aO68pJ+q82teZ4VrTQ7xHolGJ71fKI3W7I/At/PS3nueJLGrvtdzskdPEgva35TCa1B70xmh5xL
 Bdv9qZXyKab+1UqYnzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX6DQJqHUfiPoD
 9Xrd2EK7FVFbrnxpeBBGO+iU4hy/Dq6A7wFyovVrDeL5d+sM/11rJi/C0kRwAqMvaGDYqeIo3ba
 ECRIMdHs0faTvMxDm/G4r2sgDl8OxBg=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c0153 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=A4BPEwViHqwh3FuhVAoA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On Thu, Dec 10, 2026 at 09:25:12AM +0100, Krzysztof Kozlowski wrote:
> Your commit msg from I2C was easier to understand. You speak here only
> about Seca, but this is not exactly Seca but some specific model of that
> SoC with different firmware.
>
> Just use the description from I2C patch.

Done in v4, which uses the description from the I2C patch:
https://lore.kernel.org/r/89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com

Yadu
