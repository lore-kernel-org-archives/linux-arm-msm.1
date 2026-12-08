Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733256;
	b=29ad3DedoXIFFT8cNbYvupXKQfIlNR6RvQ2UrXApJS5pYg9HLlA9hUHBlvqFwtU74y5h
	 53LALL9p8k7IXbgEAerK7ozBwdS4VnhtTluo25iHIlgkNcNsbQqhmZkzxNX7e/HSa1QC0
	 KmBXA9JZY9b7szGEcUnGeBVf3yQEgLLWoxklInRGQqwe11SXMBXyeuKc60QVjMQGcKBKC
	 B0HvaReX4xpa5tMQFAnRFaAYCxDalJ7r/PZSt1LQlnGnpveRD7VmLfDtmMkmjSWBUvVON
	 X4Yzr4UX5v3dtCZoj4QvtstGgW+gq6zLgghJll3/E9Gi8/9+Vx4ZU5/cLpsR4gb02QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
	b=bmT5Ek48qedJLrgbj1XtG4FIzY+ZANkqNj1CEDWANNS19tOc+FwCPSuBwNCcIsvxbLb3
	 7lF2PmIJhNxfVk5/uxNg/w2MsDwbvYioMncctRMRCXvxrhrkoqrH5hfkPojjfFnJ3WcVY
	 O83Xtxx+u9XGxxZsy2MHlHn/6DRBo/ku7cHhFGetsXU4KBlh4Vf5PhgU29bJf5jRCRi8Z
	 pPkX+fh3gaFp5zY3r/XPe32tzfmAk87hq7EUk+GXfk0vo8pnIOxyIG6g9E4czVnFxq93m
	 WZ4CEdQOm7AXJTA/C/4sFIdKtIbJucSKYpeTpqF1n9LKi341rjVEj62MVsGjjnuSVkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZXHToMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3ZQBBXD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A2A606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 12:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A2A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZXHToMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3ZQBBXD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQOmb1667710
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 12:34:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=; b=NZ
	XHToMFpb2SixlnLdhvQIsXeQ/tjJj9VklcOpKnI6yyXWxgzSCPKzWIVXxWXHxR/O
	SYLtpYEpXPDVlEEYsaWTuCS3upYx0NGZ/UPaeEsjHv8u9X0R2BHWhyioQu29JppV
	uxydGzoM8GyQebaRyikQ5jMcqu35/hv0FTd7f0YDmbk4qmGL50BNqSxe6+Mh/WNz
	eOOMT8cx05g9AJ8oqvLu5dM38bw9gF15caaW13W1/Q3QR2WDaKYvdLZNzLOZjM6x
	B3yUX6KVTY7mJJReYeDiTKltXa8oEpMkEr8ptHQ+1Bik2qAJSzCnvH36zV/kQ3Za
	KIurrRvmy+S5gv+bc7zA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjw0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 12:34:09 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so14572301c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 04:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796733249; x=1797338049; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
        b=h3ZQBBXDXYaFClallmNj4GyMQpse41Ngoz5np3dOa1SBkgYO0zUMCtvTZdAlWsdTf7
         ceQ2h92hD2nF31SCGrD75q/E3DswR3HYtR5lqJ1x08l+vdC7CL513cCyMzdNd3mUfvqf
         GPfjnteb4opCrWDXshEYuIRgDIk13r+KD/yuai3PzHu7tJWsCr7+Y58I6t8BD5hCFIuv
         ttrfaNKQxRHwBe5hynaDynE/NyGD3j7P+IZs2pnd1SY591W+YIY9A/ZodZJMGBXByoz3
         pwp4LcAX8LVenNafobFjpOnyqHii21FSzkFhc3pWAJoY3LgplCcYCY5NFBv6rITXgCzT
         6ngw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733249; x=1797338049;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
        b=MfgOjWmYWyq07NZ01IuGy9Ta3b9FbPaVIySKF3CAUejYvaCwRUsyMklu/2UBJEhFlN
         w4xKwqu+W5DFFlSOrRg+8czLRdFluVlX9iotaHJ++Pdh1Pyz6891q+1+m1Cmu92x2Hy0
         pmb5kzqjSk3FkJdFYvEV+owETGQ4U8cI6m7x/YyvA7N29nxDA148X6U2gIn6EzOHvED/
         1B2D+cI+hXSPwYR3TDazXdQ9pppedYfb6jJJ698LUw/Qikuz8Z9s7H6DJbwcKBuMeL+N
         O2seh9mbHyTpY6JhYnCFrjbLz7PhJLMAqVefOuQd96awPOKBkJ+V2oqYWYTFgEhMmDR8
         xj8A==
X-Forwarded-Encrypted: i=1; AL+hErH9/DwjPt3guXk39piSJ5Bs3hYm6/0IwwnSK+SHVma5ndFLiE8h1l142xotHT/aeHetVW3jXPEXLahMvVgT@vger.kernel.org
X-Gm-Message-State: APuU4Z9N0BK8VBpm35nnzuA7EPUgznWTlndOJZnX24K7pIb8dHE5V25R
	HrwaamXf24z4izlWLYPSu3r43F08F9jyaLAxwp9pOzKUX22bIO6fMuMmmAZ2fYFWIpGXwGM18iT
	qCU0cDx/tsystCkQM9vL1HIwEKQwGsi6kF1ApU5E4cVJbs46kySjcjRJhqIYoKmAvVTzO
X-Gm-Gg: AZFdTZfDGLA+0/q/qqZR1J2mdrkLm8RIQgCTrQphicE1PQWVUWPHangN3PTJHoL7aYF
	q2j1j8E2vYy2hscw7x8792R6LTUX9UJgiRN1c7CtJSHjk/vSkpKkVVQv4fl8whnw8P+R32LpBaS
	IMXLCDUYnfjBNjefvHY8WuWIqNsQxwXIukoPYCTBO5JM7Oe1g58+3VT8+htIFScV9XkUpy8HmOv
	V56HOELDo50qXF9NXj1YOk82RASKRZ/AlVR71RLeaqcSM5W0KeUUZFWAcXseX2iss3YSv5wAZB7
	VjBDLjzTy7ZBTSP96P9/UWs3UJAN2ffwE/8EugN+K4LCXg2omlS/1o/XASlF1QkpPct9ZUpRW03
	ALGHw9ML4l4Z0FWYkb76CCKWMSObI2rW29SQEF0a6rnmcFLABBwJQsOHoLFEFT2H8Npknb04PFh
	ZzKdnTBF4i0A1xyg==
X-Received: by 2002:a05:701a:845e:10b0:154:e9d2:d741 with SMTP id a92af1059eb24-1b5d70ccb32mr15377575c88.8.1796733248527;
        Tue, 08 Dec 2026 04:34:08 -0800 (PST)
X-Received: by 2002:a05:701a:845e:10b0:154:e9d2:d741 with SMTP id a92af1059eb24-1b5d70ccb32mr15377544c88.8.1796733247892;
        Tue, 08 Dec 2026 04:34:07 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm39737844c88.11.2026.12.08.04.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:34:07 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] bus: mhi: host: Do not abort system suspend when the
 MHI device is busy
In-Reply-To: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:03:32 +0530
Message-ID: <179673321262.3664265.778272182013958146@oss.qualcomm.com>
X-Proofpoint-GUID: tjTewF9SNrUzfc8BEq4kCOjHsemyDQWP
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17f941 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=RVTm2-ItYQUtVzha:21 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=clapZQLdMtV72h6GJrYA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX/UIfVbX6urZG
 JYBqDAG+YL6TCHRkicnC4t5+EYH3c5CMlT0PNmJrjgb1JhELnE5WCcCSGqrubyEmRrjxHfL1/c5
 RNrjZ8OBoiNmCF1plf1t9CGXmTQajbk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfXxC3JRSlqMmS0
 0XJ5Ij+9DZA+f6IKWgvKIuuJFQei/pqy8Rgkjt6UFA23CWtnLAHBPuShA9t6hzdXFvzlspsDgNb
 7LECX0ibOfHnu30sKB1MI4sAONVmd3eDiH9TcdGfCmBPEQgGFSPJ4f73n8ta3AxXq9zw4FCSxgU
 N4v/aDeUEmiHIcRLQGiXBnzL7EAvMsc9DPrKW74HPZVBMllDa0dL1cr+JxzgMTRjuRUSRhkMl00
 sqUiZgh9Qlv5UXo8hJ42xZxEzDYlgHkO9zoN2+8TjcgCVZJ/SEFCwTlpXfUQjQElQoAG7g8pn7i
 6M0TWoAO7LkdTKCvUmjQYhG7bfPXL4TJET7RmFcX9VXJ8/wlTw5IqCkd6KPInT4BYCG3UwLneAM
 UNCYd3KoT76Mk0g7znsCRPkGxTpM/5Sx49GWHWvL5hNwH07Ry6A6OTFsgtGJT+cVYeg9pu+SKT/
 2PTDZCeYsIkcSfBQxhQ==
X-Proofpoint-ORIG-GUID: tjTewF9SNrUzfc8BEq4kCOjHsemyDQWP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080042
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

Hi,

I tested this series on the Glymur CRD device.

Tested-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com> # Glymur CRD
