Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646049;
	b=Gat6vWb5xyAD53vj5Vf1lxY7401a+NmbYyKeCkS0ORjWvDeLgcKxZOYlrBVkm2iGKqcp
	 rkmYlwZPHvV2BqkPD5psLc5pjZw7/+tmXeNzMlvxDsvFD1zswrtHGXoVHsDZnbTJwVclC
	 3CrA0xIN1HW4x+c138Yqugf8cqJ7pf6Ihh0GRBFkl+8WacwDRvbohA2nhDK7QSOd8WC/4
	 ntQmEZITm/NIRw/phTGuYUdtoYAh6K9Mn4k5VFfGTxuFpboZoCGNvlBHZr+fFGVfr1ZaF
	 8FgUpVfMnWb/ayeaMSKVY8cwagrSIx8fFTJznEsKQhtIZeNcQenF5u0ZfAzsp23At+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
	b=tIzS4JnuJnM1xSQV6muS6bLY8vYXx04QuFAaMPcEzEBOPtAmVpYQZUi7rKyxdV7L6BKf
	 nDEhoBswkg8YcGkX4ESqwKsprST6Ims0Qp4UARZ77RW+Vj4L+SzwGEPpBnEkmASQFnxv8
	 ho9yYD0TnuLhY9MhoUrzU+cNOE+IzzdyUSJxITqYBgmHvhL3MEycR71b92/ps11ALFYps
	 LhmbZq1XRPezvtGRL0anBUugA6CxJ7BX0ZKi3lkmqp7g9EfLaPLathUB9bFq4Dv1EY3Iq
	 la+K4YrB73J1G5H8QtUC5FlfYcztH43yM4iIbOSvDeg10HzdrAqnTrGc+HwZ2zTSFZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iZvLvLNq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jxr1v3zz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B83A606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B83A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iZvLvLNq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jxr1v3zz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7c5840443
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=; b=iZvLvLNqweKKGMAc
	fEsTMt+Ru8uj/3Mn3WlbApKUWpDp1wu/kjfW2HhsIS1+gH5TyI8ETCM4gn0v9zh5
	V23iwd1rP06btRv3fvGy/OW1m3Gw3zmLemjpR28DOuRLwuMEorkwzyVsd5BBNbDQ
	mlYC3AuZJx2bLVvlLvPZuJvvyJhOrY0rU+yBIsOTtRrl1/ZVNyZ4GY9pt3YSJwpp
	Ig2pLxH3cCG40b4XAJpCRIESZE4nIvtrPR+Kq9ptW8XJm15I+1zXeEMPAtkwP6eQ
	mltBpS4NReze0GJyuobBmHaAH8nUKMfrYU65lYdOHaeE0LvcGibyLZnSg5pGcGlX
	Bm9bRQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hepk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:20:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-530cd3dff25so5278591cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646047; x=1797250847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
        b=Jxr1v3zzmWbTxiL2wogs16etzMw0N1Ns2vVe7z0JEMW2qxdqeSs9bApnwguF9RfD5L
         cSo9z1BwoUn8ObtuMpYS4hnOH1ccfrXhYHyn9co3gOCYmMGKyKyvvXho879QzKLLe8EY
         oGCflDS8X9TOb6pAOLG0oU6SqeHEr01gMKesxHbWjFkDiMLYDya2G2hrF29ahGAOpPR2
         Op0e6UIHEALYSYCJuLq34TFk+7nEAy5fnKIV7rrSBl3qJrlPZnZ7dOzhIg7mQTH5dXy2
         ww4ypXdrQGkq4WNwY6v3M9icGQUnCPNWQrFro5tNjj7Ny1oeHQRK+d5QLMB4JGH7bFHY
         f1cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646047; x=1797250847;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
        b=VcXIKd/HwiS26J42Y6KoDwNvQ1QXUAta7eupZReKCyfnd8Ijpd0M4QERWTtW70D5QA
         DwtpRbCXsW9bFcWwyD9g4bySLkyvRBxcM6kdwsHZFPKgxVxUS7aYSG8DAhmlYY1erJig
         N8RzcvWpjzHW+fwCRR2VE8NM9IUbF/rLkgF/7EAz0XhKOxNNtYXu69aJYbgHBr6jhGtI
         itRJ73mGmbPetZh9Mb0V4zQu+TpEwgtO1iJgrAITR2d6zarCk+d4aeTQsJGpzy9Z61gP
         gRDZ9K9+pPmhgnO5hxV8ZwTDa6ZsHs8R05Q6QPqCnT2wNdRQN1ApKBSGAJKrxnIa6/co
         t6EA==
X-Gm-Message-State: APuU4Z8HRFrRIZ9kXLRwi2NxeD5l9vSG26uHApwFaZKFL1e8D77mx1Mj
	mFq0HHUNQaFO/33sqIoHPstrhz831frnCSEQupCwi0yFM7GOXLqFsbMQOGEfvGiQ4k13ql+tNrc
	TGPhHb2FP0CJdnSEWqgv3lwq/kW4ELKNUwxRUbnyUY39F5TU67Wt7i+XpOTK83Z/9uD9d
X-Gm-Gg: AZFdTZfhMSqBPeB6p5yKdPSvDEqmswgAu45TgBqb5GxbAkoBpSfuRadRqkLb120cjOA
	FYzNr5HqKFAuFsIoyN60R5tGOjl4FOkgtLyNSeHT0cni3ZthCXAaY37oNB9IOyBZyE5WFMQOWkt
	vKMqyNka14XECQennN/P0Fmk/7bw0wKG1AZE077EGXs8xaKOksT47BVjvnQkUaLnfxh5DREyOqO
	CWIw43854Nvm6okgHlCl92QhdOpO0S06ZKGZHxu2HFWH8eGzEwsGAC+zH2cEIC9UuFxLg3rld8n
	u+r5bgJwipADZY+2fWAQ1ZyE/6ZBk1Xvo5+2vm2cK3mQ9ls3kbSlO//FYVao73+rK3VZ6U9ZyKN
	zE4jGm9Cb2Aozak3RlSFORKgsXEjR4ki7XDvnknIrZ7pVH0f7rDANJnwvc+DqOWJp6EaJWw==
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr130775531cf.5.1796646047319;
        Mon, 07 Dec 2026 04:20:47 -0800 (PST)
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr130774681cf.5.1796646046416;
        Mon, 07 Dec 2026 04:20:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3eb9ebsm416040566b.47.2026.12.07.04.20.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:20:45 -0800 (PST)
Message-ID: <265f0bcc-a19f-49f9-b60a-3b6f024122ae@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:20:42 +0100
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
Subject: Re: [PATCH v3 2/6] soc: qcom: ice: Wait for HWKM BIST to complete
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
 <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX1h1k5vU3vj5f
 gF7Gej2HIp115LixxtVN6cnGkk/9FjEmG/Lyk+T7TIxHK2K1Wm3+DIa3BvqNKkgiEOxxa6Btm5t
 U8yFOyzfNs+G8As8RqlR0SS5PKN9Wh5vajbMxOrZ0Fkh0uv47eN87MP5JMpH8BToe0CbEXrsF3p
 O1AzvUFtxZy0FD629LpPMu9rKpA/yJ+aRXO3UOJfdCVWCNTn1HlNOwO4DJtNO6DujA7TP7zYd0p
 hNnB/iuh3SuYQa9WJb6VaT6wlnuOAZAju/YyXWnCvu2mWAZ9ZDkr1dUeto1LLVgRDsyxypPiCRf
 OoNE67INWK4Wl/4yHLIRgRBb4ccceLjbEbqmYnKGl5mXxmMiORJt/VWqueqAUR6k9uWz0Xy8HIr
 me+JE0Uw1AMxUFJ0CBlP3KPOMWrla92Re92mztdrX3HQeFJvxcQetOh3mXFJ4Hc9kCxxG/Kkusr
 Rfhi+tFKiIn4l1h7j4w==
X-Proofpoint-ORIG-GUID: mXF2K_B5zmIU08So0ot0VHGu_4_QcZlO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX1iYG/Berh/7O
 e2aISF3QaqoVmzeSB1doD1dJTaHYNzBsCYM+o4SdtJTa2edgUUMgPS4jDpPtcRPMF9y28rqa+oN
 DXGqQe75fStwVFfgepEhFeYvHYPm3N8=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16a4a0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Vcw7zEPMarRU63MKoFAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: mXF2K_B5zmIU08So0ot0VHGu_4_QcZlO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070039

On 12/3/26 1:22 PM, Kuldeep Singh wrote:
> qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
> checks the HWKM BIST status only once. The HWKM BIST may still be in
> progress at that point, causing a spurious "HWKM self-test error"
> message.
> 
> Use readl_poll_timeout() to wait for the expected HWKM completion status
> before reporting a self-test error.
> 
> Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
