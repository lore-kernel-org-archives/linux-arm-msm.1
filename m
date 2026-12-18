Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582744;
	b=XsLWyl8QkYmGq1GHI1QanhuUxMzBu2ScD7e7cfnV1TrU5be7YFhBQekZ0bGgvuWBRUpo
	 AgK8OLEPARO2y1CyFi/kWlej/inGKr7NwEK9z0moUnACYOGY+noeEmkJr1E+TdlTY+0dr
	 iuHzAUGJuEZRIbz64pE3ocsF92+NnWq2KP9uolJ6fDRM/Jvb7gIMLAdyhWOn+mb30Mooe
	 khLVqm69OBRFdoHdkjOQ4h14X/MWo2Y6OgpqMjJZbWnNC9TF+O2NGU3N3hwwPJNZ6QC6S
	 vF/W+BcPLGcBt+DgUSZjaqy1N/X5sfeYZGBRAdWbbeHT/g7wIyNDR+ZR3V7pC13uPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=;
	b=qqUT/qFQY3tL9SzFm/tP5UqPx4vVYQfr+bH/q5Frrcr0dPZ7WCnIqCULm09F0mHiOiYV
	 6hFWexlB7eCygU9+0reSAW7EdNULBP3PtEGszVlvA64gBdyftj/FWWu6NzpWkvgEFVa9Y
	 NDhSsYtuaqKouGb0FD+4icVkPTh0Nczt4wLWSqK3d4kZMcrRrQpgSZoTbNpZIHBqtLEFa
	 MrRFNSlP4Y84pV5X5WUw9bLvblX93av8iLX2OcLpenFfSTpugMKASAooNXizOEe4ja/xM
	 0Pr0uh4+rBbSQTpOeZZ6eUPHANXE6ZbjXmYOLSPgvzDZooiY55IlIZNDQZmMx8h0PGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ3UsNpY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3YTHc9O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8EA606A68A
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8EA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ3UsNpY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3YTHc9O
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QeYF3767992
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:32:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=; b=aZ3UsNpYIcxf46lH
	cGM+hmgBumWz2UpMgexO1ixBXnMU/GwkSMZ1VxHGxowB0YPMhbnzxlCvDczDYOpZ
	uiyyictOQVVKvKh8v+GCigaE42ieySWKWmKb6DT4uCwRtTzsnCB0+DVfKEZzBlWV
	OLkLF7pX7YifX8vAUZRly2GwQ98mCjCIfCZr9gupx1SIw0UG7MHO4sY864afIw3C
	A+XfQQJWFrRxhwGJqm8G8V8i6p1VzF3Ey5F0DVZgxZRIDNkP0X6slG56hXTKjTSo
	gpqBRyL4I9CXa9wBS+JdGTCOmREb8SvsPmrKpyEymkJTknxZkezXxBAh6YgL7LM+
	IygNtA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90uttq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:32:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so4010591cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582742; x=1798187542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=;
        b=C3YTHc9ODcGc3h3k/ee5jVe/1sMY+W9q9FvhzYeLQBzRjz+7LTHq4Z/LB1tmRR4AQt
         HlgzLotG6pEziJ1xzTlNcLs5icbzmIPFvZgEU/oydayxWtFr2DP3aA+k0EOlcB6/c7Wj
         PODTJz2lIKUA11FfQsxqsE7nZ2xaUwXR6ixEVL2gz+cUUJgASv2nEHZdR35fsEZq9v7I
         xo5L6Cnpb5QyUraxumZguDqAv3nV4+gwiomS4W8cayECBgkSnOVByuvMxO3DAGkls4/H
         344/IvgVuMpBXOn2yhLaamJHm5AXj1pZ3aLEV7jNrFQYzmldtN7jeB0ejdkO9M/JAjNH
         Q83Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582742; x=1798187542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=;
        b=0rT5OxIJeT4rSTI6OH1V7wZvigHYpmgDJrVHX6H1Sz3gegi4z3Gf2MpVsbcIKQuoxS
         ibzvk7G7b1/+b4jJRBgMcNAJtQQ2XKhbgPDXrZGmeQ+i6VLR/0hd52Hi0OT9sCPG2afB
         AS8T8ZArpKdug/p+TAIdzy1pFvmGUxZSl8UMBaDN8dORDj6Xa+/Y6cpLUmuxnfTBSHP5
         Vp5kwyEdC5CUxGDQjLtTefZmUqTvVehbp8/ZmBB2Dmo+DfGwTWM3MEhScZtCMzA1OBC6
         OenpmFSH/EhF+ny1TVDGNpbWFgDltT3p4anbcwcW4kOiqwvnG+S2Ufx3w/XOVzK0bWQq
         KnVg==
X-Forwarded-Encrypted: i=1; AL+hErHoNCE3ElmnkKobRMsbVxMRbi8t0eouV79v4Q9TSGAgAzwi5u0gzR7EluilRP2SylFGMNDP/yOj4CyUciZB@vger.kernel.org
X-Gm-Message-State: AB4q+uEXczYTcEstaykFXGziZN88XqCL6YYj6/ySfN5PMBdtUX54XEhX
	cgmD4hGJugKX6li2lwhqjHpfVbNl2O/N8Y8xYks/jZMXxYhh8HasryytKPakyoR0ePwXSjd+XQx
	bXQvY/Duu3tPiXRP7uqNjBiHvL1O6PWkMfPNDNoO+CAnP5s/rz1mLHFLSTCRGrwhVeFLw
X-Gm-Gg: AZFdTZepC4Odggne6aabYUuMbb8bu+u0ftMKY1S7xqs99XlzyX3PlSV4Ac1U2VVO5f0
	+ACNj5wAaTaIf9KDw2mu3Q4XmqhygR/EnT9BUMA/9Xlkg6JMqcS7A2zoFwToinyTa7w8vfHyjgM
	hiDBp5+kvdzX0MjQs2Z83TAoUr0J9ejzc0PaN4+DeOOLIuBPCsFXoIvsZCtFpjbXgT2evkMx4Om
	7/tVwSzSKhM/tfhLJ/YVYI36xlAe8csgOxHSYuGGEB3o48z5hY+fgrcVov53ZEDzqm32L3eIgcG
	Koa4u/F+GRJ1sT4XXtpQHop54v7mG3KfZBwZCK4Gona9kNUhmxAHxkw24YV8Ze635ahllfcnkTT
	KOm6sSWKINfqJpBLSKspHsojYUe2JuPCSXHwpD42wxHz4Ir4QFk1Xs2gvYrEc6ayEd9CrZNXSGt
	U6E9j2Ag==
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr72796061cf.1.1797582741873;
        Fri, 18 Dec 2026 00:32:21 -0800 (PST)
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr72795751cf.1.1797582741262;
        Fri, 18 Dec 2026 00:32:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f16683sm242908566b.87.2026.12.18.00.32.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 00:32:20 -0800 (PST)
Message-ID: <3b149e5e-d96f-46dc-a8ff-b8ecb3850089@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:32:18 +0100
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
Subject: Re: [PATCH] media: venus: drop platforms handled by the iris driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261218-iris-drop-venus-v1-1-539945572c50@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-drop-venus-v1-1-539945572c50@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: E5EpEESP9GNsK3Gp16qAVIR0sy2fJuKN
X-Proofpoint-GUID: E5EpEESP9GNsK3Gp16qAVIR0sy2fJuKN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX4QFf1TiVHj5G
 hsFbFzczhszcFSpwzdaxGlWZbttdXZpnVbnRkRCPrk4r7xfjL1O5Jc6F6k72XKrqVEAYD1nRu+H
 nERP19b1noXHC+dlzH+PatThhaHsIRhDCS8SY73W8HszTykZorRPGA7+ghhXOJhY8FPnX2Ph9Oz
 Lf4nDbtHtcvQSRzIih4LnO0SzKXK73xWhfx0wH8c//i2qFz4Tqu5ndK5AObnXRtG/WtGcftjkDX
 Fi01fUQKDnk54WOld4vvc8tlDJGbGbsw1k3AvIOFiYJh9bVyuDHuzGn1R3+ZDC9PIErgVGLaiTK
 AfJYt8w3Lx3Fb46Boq+l2PXO+T5baNv+nGPOdUruwmkdEPqwqwAkYqX+klg/5q90+o92yX3Y6Ls
 wkIdGwVUK8xwbII8+Haui5UxYpoAO8GEbYN+UJ7V2Smgf7FVI06HksWCGAs0Oi0QaAsLegD0MGo
 dRaBtIWTLXl4b//HjJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX2JdwgACL8RoM
 QyaPB/D6Fkb+njJfo8xHW8yz76XwPtayNOcUY6nIzx1VH0V59Pp1NKNU8IfA5LnwqN8ip91J/lX
 dq3v11WvIsJDvC30gDaKFinYzvPSThs=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ef97 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=WPkHJBhtddNFyTL0300A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 12/18/26 1:03 AM, Dmitry Baryshkov wrote:
> SM8250 and SC7280 (Iris 2.x, HFI 6xx) and QCM2290 (AR50_LITE) are
> supported by the iris driver, the venus driver binds to them only if
> iris is disabled. Keeping them in venus means keeping a large set of
> special cases for the HFI 6xx and AR50_LITE cores, which are not used
> by any other platform: separate register layouts and reset sequences,
> platform buffer size calculations, UBWC configuration and the minimum
> firmware version check.

Sashiko demands some more removals

Konrad
