Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812240;
	b=QsFVaxVRijfjIYm7WsfMotUVSCpHdag05zxMYaFhKTIsi9V6qQm2gZPou/mK3K1eNpIP
	 FiG+pehzUaaqzfNmvtIIAaIa7V6czOBQM7yjSUBT38YTuMLfHVTA+BR6DJxxOqgTLQ1vN
	 wFmikX0ZXoRw1mDmbrCMyHfOSUHYgFw0f4MYjfDtnoYrzP7a8vOzU1dbNKUKiwH62vJxm
	 ZAVZGrhlNK08QHTARPreb1+usuNKtms5K5uHPSctRT7qxdh+eP/+7L5qH19jlaD7LgcGI
	 nD/Hynu/IW1mWyhZhlHrphcNR13Xm+SdMTwvSaUGw1CjyIsHvlUVK02fN7JZXT+Etyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MXc/+5zr46ohhQtv9Rsn2kfUZ7EZ3/uF9txqMI0q0n8=;
	b=2K/d2W1EfjyL8bJQxCNuE0/XvYq4OwYdGSiv7rrDSz44agx+S++pyCgRQNjf6PjGKX1r
	 tzB7SGSetEqh/HkGPKKVwuKLiLmEIPfCCic+ztQxNThHYyn13Mi8iTqgnTkI0CTIVPH+s
	 EwTDjcYA0BQ+RdBSStot6qjQZelEWuy4rOIVwna42/qopaQMaCOir+aRxyJ6FRst0Mmpw
	 O+wWGscnG1AAbA6kugCq08cKS+wxKjDv+buW1BBa7S3aMieux/No3pgm2kd42AsKMxNIZ
	 NKeBDRRN7qYQvEiGnBL8SD0SO+Pv9IWQxbq8hjoDu9YXy0LPd8CPyVPtkIOhbTWv+qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GdsByqkM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fFCoSGTt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3B7606A336
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A3B7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GdsByqkM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fFCoSGTt
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT58p010055
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MXc/+5zr46ohhQtv9Rsn2kfUZ7EZ3/uF9txqMI0q0n8=; b=GdsByqkMd8cJyCPi
	CcdYLJBms8zLt0rK28WGUHVMDGzHyT5JQkWN+53/t1+zLcRDFLibjyI0I++2WI7b
	K7s5W1ZftkbdW7QRsXdGFd5SF/IRhhpoyKwuuQWOlwjRAYy32awrvxM+dxXkwPDx
	uRbxl6eXtIRbc0N1NjUVDCk2ls2+x/cHaZm93i1S2btGSm9j+TBINCZenvpuJGrW
	CZPrWUXXNvMeyU4eYOL7dfI59BAavuJyACQYj6jWYIL/DhodUZ1rquTeLShVD0t3
	4achCOdvPbvQ8WQeLnEC36OQxJyvLYpAZxRIw01+kEHj+gp9OVqqe4xXRNwUVcSZ
	ejCGzQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591807f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:30:39 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so1463781cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812238; x=1797417038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MXc/+5zr46ohhQtv9Rsn2kfUZ7EZ3/uF9txqMI0q0n8=;
        b=fFCoSGTtzCS2CkjGScPazkOk/j4AupS3JYwyZ8AaE+e/3ZGnp4FHVJvHGYKCCpJqit
         mg85GZ5mjwQbefj0nLuYbjOH8l6S5XBNqdFtBBcGRx3zoThMGg6R3Lr8vSsCF2DD68rf
         v/31GwZTo4d78Z5sinmlPkjOZINwpvqQmszfBi7M+xFqsVX+QfIHNHreyZBAXjWqp5UC
         oWDOMOyfyL0N4VkaS59/43677/ErYCaXKLPEYgbHcXh99xe/r6CElXlsBQCK2LOw4xZQ
         7rfmgvH0mpDWNbdtHSWv0iAHAX/ipRra2Xv8Tkd4n+Q29clGbHw8Ula6OQuECj+YWjWb
         rLCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812238; x=1797417038;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXc/+5zr46ohhQtv9Rsn2kfUZ7EZ3/uF9txqMI0q0n8=;
        b=O8g2U6zCsNW9FaVw7LK6e9wsWZ6W8xymgIp5e0d3boKpQ0YOv6iV1niqfh+/f/1aov
         z69iEv7GCyDZ7wE3iIlJSSPypfeIAFRMGzCfkfXHAQxNiOqGMptBrVT5Qflhm1IVhvoG
         XKHbfad7srH4uj9TrFqEQ+5GmqJJggVuiSjx9VtyDqeR91jlmE7LqwRL8t9cbC18N96I
         hj2q1IJDaQAOtlYB/m+elK0xz2mkZpPaf8AS66C7J98ImN/dfubuHtyiwMgG63KiUBaG
         s0jKmMW5/FYGwL8YEHgHFAC5RVpkEpRdNc1tjXTWPQHLTVVDZhD5fBBsYkllyTAnt/pG
         RuJQ==
X-Gm-Message-State: APuU4Z+LUZh+sdKqvceRVvGhFE+U5Ds9wOL2X23rvc+2I4gVSC8VF26+
	5orZrddiepjX6yNo5hRN3ac5wqVnBpACQY8+QGsSF2eAmqhpyqkpI+4Cv7kCXkGYa6lQ8FH6J2q
	lrI9kS7xMHHOW7vsHmvphzKXFErLrwqIxui7nB+VLsCC+QkOH/nOsOYdHFahJXJL3SgCI
X-Gm-Gg: AZFdTZdCd/h6gGIgkRe3eONfW0Uq1MDJqIdKn/VcJ8nlkOzEIVmTod2tNKwjzXqla6L
	/xgs74J9KaOdIACcTv7BpWz0Nl+nm+iS8BPXdaGaj453HAVn8IKI/0sAk+jV+cUi43ZE1e5RPkx
	vmkOQ0a4cvxV8TVRc+KEJL9c64FiWPQ69s7Y11qNyCCgcampou4Jh80Lb3E8n2Aj9LIkBVIopbX
	yPWXhuWANEw5M3LqPFLKieq5l5yVuqHRo9P3IngfFQ4a/8BM9eaVQgAMspk/TTqlfeyiBB4XlO+
	L6lHofJYP6nVtJwJw8SCZXKyogBHtqloSZDqPogCMPXwVBhEz2NLjXDF2vO0iPBRxCiQUjv0gJa
	j7WriRhp5d91x3V5aPcIS8tygL4hlfh81PfPhwkbDsQfhh+KU7veSiW0GSAFdz3edgtghKg==
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e852dc427mr10264181cf.5.1796812238013;
        Wed, 09 Dec 2026 02:30:38 -0800 (PST)
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e852dc427mr10263121cf.5.1796812236690;
        Wed, 09 Dec 2026 02:30:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8e33sm68381666b.44.2026.12.09.02.30.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:30:35 -0800 (PST)
Message-ID: <025440f3-630b-4038-a3bd-435778943503@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:30:33 +0100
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
Subject: Re: [PATCH] drm/msm/a6xx: Fix unused upper rail bits in GMU
 dep_arc_votes
To: gollusciolorenzo@gmail.com, Rob Clark <robin.clark@oss.qualcomm.com>,
        Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
References: <20261206-a6xx-gmu-dep-arc-votes-v1-1-6613b5f90478@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-a6xx-gmu-dep-arc-votes-v1-1-6613b5f90478@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: n3Pn20t96Fb59mG_xGeHXeZlVVPlAaq9
X-Proofpoint-ORIG-GUID: n3Pn20t96Fb59mG_xGeHXeZlVVPlAaq9
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b192dcf cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=qPQVqiqi1YZQSncQ3wwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfXxQ0iRycfucQ6
 p3dxqvBEtnoCBbpzFtiyK9QHktZeVyhu9yZdbQ0ddZKvfQrgIND9bc1ZAx0vnQqBHr0x0OL/Aul
 VjJsn7Irds1T6tSMD1LDlyQkUImm+lM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX6sqChcM0duIS
 mjQydSsyJvtcK+2/LB/4wRfPYaHZtzzH1LcMS5J6C7yxqqSpFC3eY6ShKnqwtcAXVmtc0udnUnA
 76EL0P1wMesgtVJSc+slOLqkSbdGa4R++jcJT/uOf48a8s65KP5ccfTgPlwg49ywvIlCHAzr0E6
 JnpHUN/H7q+op0bsi02WpRmoZbkJgeFbgwVmxSnFmE0ugbpfkiyFgxv1louVeVY3jvIEfk/9mGb
 z6tCo0AkL4QVdy0jOb7iTQMM3nPIdanPFP1WNec9RbNh1PCiHmzCUBTnh+U5I3vDkH1pl/RYEH6
 GH5YV+hsmqINJ6CTvuhVoDz9xyuQ6jwYHN8pGRLRBioAi3u8Uc8kAEDt4d/cPmJDmW5d45cBX/n
 Q+9/o42+1TYKi3kbNW6Qn2Gw4vpGP1GNDojRp4zVWME76Y9eCdmtYxpe2dZUQy3qLEbAv60LYyB
 tXG8SX0EeKczslI3yEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

On 12/6/26 7:49 PM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> In a6xx_gmu_rpmh_dep_votes_init(), unused upper rail fields above the MX
> index are populated with (0x3fff << 14), which sets bits [27:14] and leaves
> bits [31:28] zero (0x0fffc000 instead of 0xffffc000). The top 6-bit rail
> slot in bits [31:26] therefore encodes 0x03 instead of the unused sentinel
> 0x3f.
> 
> Use GENMASK(31, 14) so all unused dependency rail slots above the MX index
> encode 0x3f. Targets with a BX rail continue to overwrite bits [25:20] via
> FIELD_MODIFY(GMU_BX_MASK, ...).
> 
> Fixes: 06cfbca0e1c6 ("drm/msm/a6xx: Share dependency vote table with GMU")
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
