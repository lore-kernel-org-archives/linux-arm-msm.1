Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425912;
	b=JpE07BJHbkEOgqnP31q1qLAklMsHx9D2Ggt+XfKcOOaFQvzlNlhMXOTKxzlOZd32TgPp
	 ZQDy86RFm3LurzIr3V6nELv2oqpj/E0T4O5XjQ814sgmJ4AyoT05tUnnkY+kx9hMx8JUg
	 Y9UVtX1yRhJFua9mMz02CTC6cHq+Qr4SUM7n+nHtWGrFUxH0M+GUd7aCM1Y8s0izvGI1U
	 HfK6WJb7cOD0Ygmpinrx9ZvqdbJYpVxY8ydM5UYLvoxvuM6grzOsCam078Ri4LgOt7bqo
	 3ddBO65e5R2Nqwty95MTz0uafYNa4Ph7cKIJOWasuau1jxn/+E1++Ovx/o0K5hQw8jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=;
	b=qx/s1Ucc6B+IHz6GUA4X7dSDgm23CDoBWlIycNKGKM4EedakiZT+sF3qzEjRbaV8suVt
	 JgzP04DPpEw6eA58x/JcfCNeK7fJhXrRnjq1ZAHfA1IkL/JPP6Lo0DVvWOwIC2RrTERRV
	 gYvRlAr2810E0Bvm+Jv7lud/2q2Lf7Np2KTFz1n/JUvtYkXnFvwEOnWV4wMD/Z6OLJr6B
	 ZDUyr+1Xb03MuIASGjivuJyjnpnH6AucLMn9wetyrSYYVy05hNf41UR54c9vLRoOZQZ1D
	 nRxxJP/tdo6DlvXaYRmr5wKk0N6ITLiD/4z+JTlFzpxxicTDAj5nUV8oM71Skdc70OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MRaFyDow;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rq4EfaxN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EF2606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6EF2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MRaFyDow;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rq4EfaxN
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGfQ258820
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=; b=MRaFyDowH2eBIRoE
	EmlDyZAZlyPCfbHhXS39X3aSedQAlbV5UZb8has2pImBVA38RB9CeuKz27gggtAt
	JlxAYMTEAect5kf3+ZoCBE9/MSbh6L6AwhCxqcpnOnoj8GSyojKVqoeAKh9tiseR
	1DffjC5+yKRfJ3Q5m6KPPPNVw7Ooovnv7kN+UlECB+PaM1p1jQullivz6oXNU7Q+
	2uTtW473EBAiqUnmnwOvZUjBm6jwnxEYbs/VaoSQHUelG61EPzelU4WZUja4X1EY
	a+sLZMrjxEo712HFKlw6Dw1FcVLw+wdBb1gpWbW/iaDEpudarOqCz30K9gA1rz5z
	KUmhDg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gtj7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:58:30 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d55ca2e5so65418b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425909; x=1798030709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=;
        b=Rq4EfaxNmTAMmx+mkBjeOe6DW6HyC1HbT/0pItfKG9v3INpyBmeCIqwJWmICouyhyf
         V+4ejxXf7PW7FR+iB/8246q0M/uL/SA73ZvlJwLUYvZXB80kp441V/IyUcpRNzuzvORt
         jU4v1h55vtuXd54aGYC1CZS5wNvS14joZ2FckCFEyF6h895c8k8PCtSoim+LskEYPV+A
         23RUCgISzRrPhve2QnB09XRAN2fqIzoIo+R56H9KFgr3N+Wfmbp/dy1MqrRImEz2DR+d
         yb6Fc4TmOiJIg5ot6vmei0Si0xlciN0y2VN61LzztCUxnUd4j40xAOa2KZBnzMeQNXM/
         RnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425909; x=1798030709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2hC1GsaSsDt1Tl5zI3IpA8PIwEmJrB8D9lxly5Ra7E=;
        b=hkeBvyVqrPwDIfhNyLr2n8qDlP58DheAxvk3rhhdQ5V5x4GpbsyRO2KdEJ/6AQa/JF
         BZo0wQzfkH6tnVsjwm7qyKlamEXLdnZ0eZgdYuMMLfmioUsPAFEDGgHebnSEJV8HNLdx
         Z+3dsLQ3wxLC90j9j6NNwmuoCPaeKqv/s36hHwVtUL3OZChZcEWN4r56EucTqhv95aEz
         lmg+G/4K+up8SunoOQT41tDoKaTZtrFqUfr7SDPO9EFP90N2QltDGTPvwEEqbg17AljQ
         9BWK//mpsVyfdnuaZE+gv+KbdBmdY97eW94poYHStw2XsqCIv+N8Q6BrfgH6+NMaECtM
         RkFw==
X-Gm-Message-State: AB4q+uH34xm09DeFj1eyf8xpfrRxcFfrTD6hUh4D7dFYdYDOGpNvoVSY
	JJ6tWCS1XQrA9XgaElz1YnZ8Bp43VRGtzqdT6O02oArt1F1XxkqR51yg8/7n5Kcr6zRhk7fp6FD
	2yTkYhQR4qV7OaPy3vHvAwLqnwPiGth0JV5+AYM8Wwu/Eeu+wbz13CCrBAXHdFza0EB+pBtAOnz
	eX
X-Gm-Gg: AZFdTZflkdCiv0OIDEEYkx+EuHZ7QWYerQ/1OYUI7Njsf0EWeJmwgYXTnTIvHv2R5k9
	EMl1aRptwAuCQWDUD1ojLAJBSTKCu5nB2TpHkLZymtX7Xjh+VDUj2j5xA4Ur5hEwIXI1YgbknEW
	UHe/2zssVt4wdVZBcAVf8eeq8ExKODvf6BmlUpvBPODQvaHlSdrM2lP9PtED3SE5M6wyR6p6t+h
	TOKITWhkDlWQWym+Cq8mEPYecUZY8W+AiEhaBNmKYY7hQSBnlPmgzbP8F5NrgYVO6D7hzh7WK2Q
	XqvAG3Fnu8m7lSZIM5dL7ezf/s+puKrWz1e0GtZZujCvg+jOG6+/Wdi8XGM8m+v96m8lD1QWiZM
	tFoOuqCqhEpRN4zFAlwNWNc14ltNiKehneGYN2y3eMLRhHM5xtuXXvoawgfDaZu0mKF1IjgNjEb
	VncwPwOV2kbYKyDJMHmqCTQ3JA0b115y7BBgpk6ijWisT2Gs0GDHtxxO0wnWklMSzgWFD8Bf6jD
	CI=
X-Received: by 2002:aa7:9e9d:0:b0:8a0:646e:7e16 with SMTP id d2e1a72fcca58-8f08d2e93c3mr2507032b3a.2.1797425909505;
        Wed, 16 Dec 2026 04:58:29 -0800 (PST)
X-Received: by 2002:aa7:9e9d:0:b0:8a0:646e:7e16 with SMTP id d2e1a72fcca58-8f08d2e93c3mr2507005b3a.2.1797425909004;
        Wed, 16 Dec 2026 04:58:29 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8876654asm5170838b3a.36.2026.12.16.04.58.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:58:28 -0800 (PST)
Message-ID: <593e3c08-bfbd-44d6-9459-7f20dc1f2407@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:28:22 +0530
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
Subject: Re: [PATCH] scsi: ufs: dt-bindings: Add compatible for SA7255P UFS
 Host Controller
To: Krzysztof Kozlowski <krzk@kernel.org>,
        "Martin K . Petersen" <mkp@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <54889078481dba90f31a794aae19ef81b0fc813c.1797397676.git.ninad.naik@oss.qualcomm.com>
 <70023091-9167-432a-930a-940d19c3c3e4@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <70023091-9167-432a-930a-940d19c3c3e4@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: fCF-B1ComytftJ7cATPlOElrAB5-uLq0
X-Proofpoint-GUID: fCF-B1ComytftJ7cATPlOElrAB5-uLq0
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228af6 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ymbKR9tsC9--HFqUVoEA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX3S4lIoG/OcDD
 q0d9ej5h6dvbhpgqg+zerq7ActZisWPK/Emzp5rgQeL+muM3IwZv71il+/2NlRbSMrA38fgEfJw
 5VAMKXQTFOgL39LkkGB7GSiJ+0yulxY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXzYJ7G2WRerwv
 cLEJIqMUhIIvL8s1KQH9l36cyDCqHhkjTwTZQLdjzF3f2r+nWf9oLVM6sX8jlmFZn5gLdGSboe0
 cPmfqN3u4wHuEypDUB77Egd1AIWCBYIz13DqrUTzYimwtxYM7P5aKC5KZGYtHpffC6WXTUiuTtC
 pGDx+4/u1MCzTJyUqHJ+46ayzTtzuEuJR8nnrdbDLIVBqdBUNWSpwTKdDVQqjpDXyymrkRg8IK8
 iW0zh5Emk6vQ4KnAYmHZiPjVEmUJ7U5nvogI/HqKApjSE6LJJVpCRo7GWLZUABaCau1CL57c04G
 KBcT8P2DxuzA8aD7aZ/Vey+2Jy+qGDi9gpZWdXPUp67nKyrOplc9Mqy06oZQuq1WDojbMD2kgVS
 GDMiVOiyQRrU72uVQLMQ7tRxcVuy9O5k8JaszXvI0hZgVgs7aRpsyj4CmXZhHHVuficMsBUgQzr
 X4T0S3Yg/ae2rYvMr+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:24 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> SA7255P is the automotive variant of the Monaco SoC. Like SA8255P, its
>> platform firmware implements an SCMI server that manages UFS resources
>> such as the PHY, clocks, regulators and resets via the SCMI power
>> protocol. As a result, the OS-visible DT only describes the controller's
>> MMIO, interrupt, IOMMU and power-domain interfaces, making SA8255P the
>> appropriate fallback compatible.
> 
> All this is fine except there is no Monaco SoC upstream. No such name
> appears in the dts and bindings, except Monaco EVK.
> 
Right, it is QCS8300 instead. In v2 the commit message will say that
SA7255P is an automotive variant of the same die as QCS8300.

Thanks,
Ninad
> 
> Best regards,
> Krzysztof

