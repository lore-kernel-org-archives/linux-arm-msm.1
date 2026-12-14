Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251739;
	b=N4a4n09hwjFrRO5BDSydYbPUt3kY4uGWpvxcszEuDTLAL7dRuwhItdIwVSsaviIH363g
	 8PRpsrRB1mfjxcpEnQlMjxZfC4narPAg3eqh0Z0qDVPeWNkTCXjVT3BNiYr2oqWzPApPq
	 NVT86xj05T0qZHdeNCvKGLU8a8YjsaldBTno0wl8XJVwihDgblmvwK950wpgsKMEldRsC
	 kujOYpd0IYV6yvGuy038WoiExI6S9m0fE9DFbBXZXlx7dN5QCARtph4k6T2aaAlsC4QZH
	 s8SgnF6ylAOcastFQBUIOz3yLJZcuSTu3g7dKDvYwWVNbTZBj//IEj5R6ad42eOLaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
	b=HnZmrHhJmV+qBh4xUzVHQXkxTFZEbOajrtYaR4bd2BTopuVsecjPfMouwqDVRcodCYtC
	 vQRiYsfArNiQ2aRWfxgQEP9MnWUIEHMEbnR+UBIr1LocOU4auIC7eF/X3Qs+iRB8/LNZl
	 WFjaW9pAQ5IV+ElfRxAkxtIwXBjNLBp4UHQYvl73Ta5AcuO9gveYZYOsAwpzDjctcV760
	 aEZIUyFgwLwBwvd3zeJ2DhXAJ5mAhNTbfo+qLB46nbrtGR7gU3U2iWEzrmhPgOBVkXKAe
	 /inD8z75Bhgf6i98v32hjHrJn3sOGX8WSNWB8cQrsV4WuThGovx3Y5enyq1EfqPq3pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WO3iqkRC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LyZtaOFp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E83606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WO3iqkRC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LyZtaOFp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHXV9633945
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:35:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5EAgtGFVRR11Mmtp3lfAOFaU
	5Krdfldq4vd5dAPIFYQ=; b=WO3iqkRCc6aK4hSRze9aGQCwZk/EaIBqwVg2x3d1
	tqpzcakFP8Da2ZLzSvTJ+AOaV4BCbMAz6xinX5WZDC317w6eZMx/XWLezVjqtbZr
	G2FGxOpkTlmbrfFbs8ac1lc7Pqas26RsdlKJpuowy5jm5JaeLCvn5texuTh2yp0s
	TFeRUgwn5EoBKnMXipbbhuG/xWVjgMb0NAB2mTehX4+fMCUkPSrlvMAGooXQJb2z
	fCGVfnnLh+Sa8ZN3QcsJnpcflFW4vncbPaXlDRBqKIASFIPOFmMO2c1ge6l8InsY
	BsD8V6teOl4mCLqsn1IB4vCOJq1HNxeW4tQJls/R0NhLRA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsj6gq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:35:37 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923c1fae708so45288706d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251737; x=1797856537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
        b=LyZtaOFpyUmsIZRB1p/FPGnyT3T/FxvoV3TollGAOEHzev03pyn9fP6oy7xDroQKIZ
         lyk1sVHEQO/t+MLhFHpRnuiOV97at6Mfu03pByyFyxnIfPXvx5fBzwouFSlcSQQ1pCZE
         w2ZbRLuADXoAa8wnRezrwVBnCeAlTuqj2QUNK+BdgV9zc08bzTRtG4/MBapwdjoyJJQm
         eLqYydMZkZywm9+hjSZN1ZpmYFREj8HTyYAvRtZ9xVKwsTinZk2x6cKd5636eikSGKUg
         toy6kVVdxp/Kqq7Cnp03gtRs/b9UpEjEdi+ROLmU6UQC8BqRKxAZ+woGOew2zpqom7Gc
         qPMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251737; x=1797856537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5EAgtGFVRR11Mmtp3lfAOFaU5Krdfldq4vd5dAPIFYQ=;
        b=J10h3u6xnb/p2GOApttqA+MNMH8hEFbmWPRSRubM/4tpTRXvL8o3amYo1FoxDKtluP
         YXW6QA9T4BgVydY5tCeeqiIHFzmr8DmDam0xlB1JKuJ5t6DfMtTgOXIstSGA8tHfUVya
         Yd+VaJtfWiMo7ybiRFjc/8XfyAqLRwK5X5ecSfjJbtaexXQ3Epn9CcrsIuKZxdhlpJGP
         2CEeTNx+nzEZrHqrZi0VBz7OZbMTFhGWtzo8APH/vZSpbWRYNTp2DPgAbONH5yDA6CjW
         eMX3bjtj86XbVRhY3KMFVpyU0haZcBC/5+DDkMs5xGYQE0AmFby8W8UzA7H3WfYNxTYE
         wlKA==
X-Forwarded-Encrypted: i=1; AL+hErEYAG9wiRiVRrGoSwPjDpmEbR8tjO7qwXFB/XsqQ1Zs8eOuTskn4ZBqEQBsxgZpUbXUuJ/h/mCwHuPX3Xtj@vger.kernel.org
X-Gm-Message-State: APuU4Z/bvLzpHsxNZtORCg2abIZVUN9dYfhfJGOykHp842iVcJiFUqjs
	1Nl+W4APkOPH+beOCGXFXP+ojlvjLLzm8m/J0+7evgAXfO3dEX4ljhJBOAcy5ct7rof+kx18KuW
	89Kux221NobypxSbuS3NIcqVA0VxbZyCmmSYHKVNrAskUoAwpRcHMtJYPxlNjkNvdBmxkrD7d+S
	Z1
X-Gm-Gg: AZFdTZdWP1dPx56M8RSWwk1x5n544CQ/v/W/IWjhAKwrYlWVGurKk1z84ZeasIi6QbY
	mnv8NohAblxdtFKab1h3CoKs+fxsrMqI9TeEKjAci0nTLgEpsqafKbIQnlAZsrILukfO6DMfjjP
	bFzJFMriIF3ibiSNjBRD26i1IrUepN6Z4BIB/g5a7eY0h6ww/S783BgPAZbZjC+EPUmcCzIGU80
	aNmuTTV8cEonHJ9+VBJUZXpeRPGvf2aH2Er2/bT7Ksp58/fmhk+/QAZGWu5gnZhZJ0sKYu8N0ct
	53p3q92SNY7ysaTS8NqV8HAhX28Ww2TlAhFCECUkjGBT3Cw1UoL/uY/R61BBsDmcUd0U3xSScrv
	r0GcbFPp4jHc0zLu7Kk3000p6xIZNigtRX8ibpy8TxniCiFrJBImJTV7iUvpNuy+NZMvwYLaV
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61543871cf.32.1797251736875;
        Mon, 14 Dec 2026 04:35:36 -0800 (PST)
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61543301cf.32.1797251736242;
        Mon, 14 Dec 2026 04:35:36 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm9833311f8f.37.2026.12.14.04.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:35:35 -0800 (PST)
Date: Mon, 14 Dec 2026 14:35:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb
 reg values for cdsp
Message-ID: <q3zxjxsgys2hfhtjg6dwjioobko76gmphkfk5mzw4eg7li3l2i@2qnso42aqod7>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfX5YzC/3ly7k04
 U38WvzYDNDzebZn+wLW3fZyyfUmLHNutvwOnXnNRnkavy0V0Q/fu+NGzRIMru4QWl5P9uSKZr7G
 BBftDabaSzxv4G/Jn3JTndoMPLOKNv0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OSBTYWx0ZWRfXw6qAkdvZdUif
 dZhNkUfSf8GexqgGOp3yePhvoVu2kGEK5O1swBmU2pyQ/fUBmOIObna1vGb1bbTt5mk78j+ZOzG
 oMoGVnzWBDyntMIziWzfFCNs1LQQDsLJmP6DQfR3wNAHOMDWS1sL09t4Q+XjtPT7Vo5OShRxzlT
 eWLDWvHPzL1Y+qhpXXnSrGcXpTkaPM2FsT9WjBzOg5NokZCxz5F+9sDN3jbJ/bn/XTyaCJOVqbD
 ciRrMZGyUS80HD/lP0ZVL9WNkm2eYJpMmVFMLdFm+bIJP8Mjxz99CAw1x2IyL9jC4qQJIZtYMUA
 tcAFY8c10jfF3Xw677V2WHHH8+OOqQmTny5AT53ldpV8m/FEJ6hOpgfU33Emq7cp2JD9YRXt/4b
 Pb+m6zy7/lPBk6aE23ae8TjEdG2zc2siw4dtXLAgRqDnKIc8YbYGbVEuClfNWXChzPa261Pr7LA
 1xBiv0ZNrCEsPvwxoWA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fe299 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r8lwFQxRa0kJsQyWaBYA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: HVpciSWgAmS52fqMXXXuxYV3vzVjwqdf
X-Proofpoint-GUID: HVpciSWgAmS52fqMXXXuxYV3vzVjwqdf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140049

On 26-12-13 15:54:29, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
> compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
> their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.
> 
> Fix the reg values to match the context banks and rename the nodes
> accordingly.
> 
> Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
