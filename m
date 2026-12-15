Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354714;
	b=MQCG2vu7dovMLlos7EA/Gis7HxBV0KDr81lZOIPNn0w2u8LHwrIskLSClxFtLh0Ow9K1
	 PPR2KIwhjLYFrfxH7hF5o01X4JEuKILqh4O76EB7hGoZLY1OTBzoTkK9I3Jyiljt124r4
	 VkqjOTZQFucpHax4u5aJw6fRO2QgPRIFtMLWJYPfoPskjtWg5zrFeo2Z8yQ9VVryDVZFA
	 oi90MeJV9ofLHfarjtzHNqA1yHjtbBgLgEJ8VCNszJDzoeeJz5A6+l/HMIM+8vogXl6Ao
	 690/Uk4zSseppxA/Snc5azaRNrdM4AL7M07O4+djnhicpiGn2sRA4k0JtirDOp+hq0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3y229ZtUvWo9tLMWUrZgi9bT20MYb2zWf6DdScdFJZE=;
	b=18Sg2XE7YpZxhEoqFVlxAexsw85cpD+O0MxBQqFO4pQXu0WgTTKIbNL4JVhfOyeTc8GY
	 ekf7yCp4MKbQJLd2wA8tVtQvd6smVxOj2LsaMGAepLvnpmZOt7Sqx0h+Mo8PdEYNgSJuO
	 2JDHW43W1q8RJJFkb18KG2ZtRiAVReOr25OzOAZwdEFnFHMvyzI/v6FCUgR10yUIxMUo/
	 LYm6tV2kNJvMYw4UP9QBcv14MHFyvBypdCMD1GfSO4mTbXVYUxM/ffXja6Qet7e+wtei/
	 LSCqN2h763+QKa6i8FKuWkPFk3oqNGNcZoyNX3GmqJBAn46IcmgLTUpzyh6vdgnHqIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzaFhiEa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X/PSHLqq";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD881606A332
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD881606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KzaFhiEa;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X/PSHLqq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxgnr3730758
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:11:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3y229ZtUvWo9tLMWUrZgi9bT20MYb2zWf6DdScdFJZE=; b=KzaFhiEa2fEnK+Lv
	YbEkZPK3rB2Nl3l9DgwzEZ7SUErCnwOc+YwkkQ99jeGFAaNAc5fK4d57/PQHh+w9
	AkPP2VnEiB/QBQmamAxERsy2q0qGBBm9gsvSkw1PoPn+gnKcINscaCFtdt6ryEFd
	LL3by3jpwjz+kvhdE3IsKQgHUUMrTJQCqtxxho3AuSActkyRDg9KLWe6g+oAIUdo
	bWky14eVlUTtN/oqwYHP2y3C4UWfuzRiOd1gJOOokiTKhPOruqmzYRVRYSlpCOS7
	tCJgfQIxq8nvE04s9ia1tRUHAUa22JnNrpqBgHjZa7L0U3pxXBUydQvlvSmc8viz
	nBYP2Q==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2hfg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:11:52 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67a781c1069so1621556d50.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354712; x=1797959512; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:date:message-id
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3y229ZtUvWo9tLMWUrZgi9bT20MYb2zWf6DdScdFJZE=;
        b=X/PSHLqqvTDtKLhVZDhNEralHHsRxOvNowsV8E2+nFSfwiNzNP0tLs2vVEWkl5wJUW
         W8Z9C4XVZViswLBNqZEGYrhnml1FVjJAfqW89poFEBB1zaWicq9aFfhCe+/W22gM2lhm
         sCEhafT2u6lTPPxhzVXJN4QlnMyEhnB8FOPBh3KepvVtKmfZVxTGrsbLpvj3lwpjxXsM
         HMXkGtq93t9VVls7+t4ZNTSt0eDP2kn/zR1kBHfz+/edJ9se5PeRIuv/XuDSUCdP/9Y+
         qShnaKRl8nY5Imy5owd3GNxrsdIYBjzGZ8i2Ys37YrqtyBji5eCV5tLxpeKWOUxSXSEv
         nJuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354712; x=1797959512;
        h=mime-version:content-transfer-encoding:content-type:date:message-id
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3y229ZtUvWo9tLMWUrZgi9bT20MYb2zWf6DdScdFJZE=;
        b=YaXgZGFucFucchrE3h1qShtVwJ94GS4kTqtet2Nwl3aeCchgi53C0VdPs1YinkikPy
         I3t2UN8E8Wh1eBdpAMRb+6sSG55Uux3lnpxv2ZdlhaVoaz7vj0PKD4qFsdb0vZ9WMAyo
         v96l3H1ul+n+hmQf5ilvUOul+/bDPYPgipOgpiaA7pe7tm6tJXEhWXqTxYg9qDNuHocQ
         dg2zzJJN9+mMwoI7Ke3o/aQD6rr+ZSOZ82UPhyDoQdmLrEzBeNXxomGt8ArmL8o8MAey
         YXsEY5M4RUr3kRoew05zBpa4jUncUztTWsKY9T25vOCtWbWa/ZtNnaqIF5Bsy7L/Ee7C
         9PkA==
X-Gm-Message-State: AB4q+uFaoUfQK1wm9guRXeWl4u/BxLF1krKW+gsK1hUjCh2YZlGoVEqF
	MG/gfkX6dHHJx79p3eSZ4aZmm4dkV+zpngvvfKnptyxI9Q+BDg8zxxX+Baz4EXpcGi+WTSUokFG
	u/GgWZS52/mdSc3yM1aurUMDyBPcam2/PqaGy1WQKLR83pbbsxbqybZPOCW1KqFV3Ff7W
X-Gm-Gg: AZFdTZd05HfMe/0EX8iBs4m7MMOJafntras7Sbrq8ZrKMt0taqeA0I/EfLyXKUHeJlN
	P4Wh8hMFfGtws9PIZJiBLGoXJPMe4fHhIOzWKWbTPOZjD0jCtwND0Nz3vTAygrle20ckd3jZQ5z
	LkQq5CyqN7uHxGeNIdpPSrRTBit5E2TILr3n3nGvTffHX+X8SC60/AWeMH9RsA883OXPkY4rMuZ
	8hn+lzV2X0NW53zCQs/3czf94I1L6JqjH+scwkx+B03GnYWAkZkz3IZ5ntgKmZQUMVEApSHJpRr
	pPhXRAqqjFCqSqTOCzWBhRO2FqKNqsiYaG44M+JEF5Ku0I0Unxaelmq+25DL3sIl2AHHBM/DkfZ
	ophnYoNw4vMq5u28Qn7797y/IlxoJZN6VLxxmUguu6VGiqBQgxHtmiFCVKUBr/MXGAFDx/RZWK5
	73LaM5R9H2Jzj8mf6hi15tcpNQ6Osua6GOnN7IZeYJJ3NoU19jrichoT4=
X-Received: by 2002:a05:690e:bc2:b0:67d:affd:e015 with SMTP id 956f58d0204a3-68067dc850emr5408070d50.37.1797354711916;
        Tue, 15 Dec 2026 09:11:51 -0800 (PST)
X-Received: by 2002:a05:690e:bc2:b0:67d:affd:e015 with SMTP id 956f58d0204a3-68067dc850emr5408048d50.37.1797354711204;
        Tue, 15 Dec 2026 09:11:51 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680953a8d7esm932825d50.14.2026.12.15.09.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:50 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject:
 Re: [PATCH] drm/msm/a8xx: drop the Hawi GMU CX regs that abort on read
In-Reply-To: <20261215170528.133894-1-tyler.baker@oss.qualcomm.com>
References: <20261215170528.133894-1-tyler.baker@oss.qualcomm.com>
Message-ID: <179735470951.142004.8312984000540847114@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:11:49 -0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX/uJn0OtqL0eS
 8hRlChrqk9euaRna7ryQ8xi2lRIPA4J5BegZLpTzqWi5+JqKa/fcE7TupLe5xg+c+vkUujBFVlO
 rIq4pHkqtmgyr7OfLo1V9YkKfuWsXx4=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2174d9 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7LLPHdsl4_J_I7TWPeMA:9 a=QEXdDO2ut3YA:10
 a=QYH75iMubAgA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-ORIG-GUID: ybv2iQ19x0YOY0ipwWRkuaU-NQ4qGDiB
X-Proofpoint-GUID: ybv2iQ19x0YOY0ipwWRkuaU-NQ4qGDiB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX6T3bm+9zDKvF
 6WnQJ/y9MOHmqAZadL59pqk/+6vIh8joQH32NySBOJT9XNNhFTbUhYuBtki157CFfvAFa93XcMv
 AL2cnVfYDSMXWHFgNlFEHUUbitkh2HXbg+TKwLyYtwFYGpnn66pqxQc0EO8wklbaNBvZdqUiPrQ
 CNigXPwudYzTviSTn5hT4gx4/JiEE90K7utBLajcqNfT8J4uM8Mwr2W/t0o8wqXKfUcDf2Pw4Hd
 ywskQmq63uFepfg9S0QDs/WgOgqX7CLXYdN2pLIo95vVO4BvEOtmtPr34hlZwgPFSGkqgUAUeG8
 qSevbW+6oYi5euocwP8dCI2TQLC4FKbgN5gOqt2IfjNB/R7Dcuz/KYfCfwnEuZPryAdN2mXO/ao
 RLEYCG/4SbVXmnRrwi0Y82lqUC7idIpv4BdCvG4DYot7+SrOh00OxaIhdOLMGBObzkG+wchoATh
 QX1hxizECIq5vLOzxyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

Please drop this one; Akhil's "drm/msm/a8xx: Fix crash with devcoredump
on Hawi" in his Hawi/Maili GPU v2 does the same and also updates the
pairs count. Sorry for the noise.

Link: https://lore.kernel.org/all/20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qua=
lcomm.com/
