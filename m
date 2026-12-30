Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622129;
	b=vw8h/vN06u+3t/Ml6LMSgP9elJNCle50+mFAqPg+4nkT3ETwhnhSp8UvXbzsKuLwj38q
	 BlXcsMQB1daQObS4mW3qdpRttxzHB09u+LRYqJKP9TlpVDg857EtfnjF3rTOpz0m2FYF9
	 2jgtfWc7ceRS8HRWSjuLRBC7s/g6Bc4hAOGHaPNXF1bfYDAW9T+4vcMcmUZqEtZ5g+Dir
	 LteUxAeoshgkmLq4PYQxrUilu9VnXdo5VDIgwpINmGj4XrwbxTkd0WuFFSXGOGkrzzC0/
	 YhvFtUaoRU58AeTw0/WEQCbzj+0lgTJaK+lvm8zGfcsHVnxbMpPfYymYOjmHV2WcfHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
	b=ngUmWA67zGHbygO7kjnsJQvucnj8CiXIc32BtBdZp5Eg5QIj8zBeu1SXWKGGkL1SkQgv
	 e4VmHXmlaEi8duWH9nxQpkpPcYp98nMC6hhxC8qOg2Ch1Z2rkLzqJaFl4zuwaiE+kSLIt
	 rJW/1Y2d6LyE7pzz3hNM+zLKssjyzJm9OC5zWJaHVPbULao2s5VdtjqA7smRgYumA92J8
	 shZ/pjllNJikaTILM7YU1EvDxR8eLiugKwmIRs7rcUYDuDbq7lmG212X76JdBhtlxhCKs
	 qXarjZBNprDuGm2oRwK5Ha+t6rvh97xTJ+vtYDZz0/G8dFoxtRXeYRgvnDk45WdKYIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YmYm/54r";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kr7eJson;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4770E606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4770E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmYm/54r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kr7eJson
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a8Km1201300
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:15:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=; b=YmYm/54rWdPz6In2
	4uDKGfIpRisSajw4Xo1j+C6iWgxvI2BskQNw3Ghszp9ckzePp434QoIv9OqRUjX3
	NEPjjUFhxt3CP3yAAgPNQEd51FSSjD9hOyxAZEC6M93oF4jB3MS3PAQ58RemWm6x
	XYZrff7WrmKCkS4yKqsYE2LG5CjIBTP6YE7aNQuqL7fD4jcZrSW1PQ7K65aH1lu9
	HMo62cq0H67EObVaauwpeNDge3PtmMZ2G4kcsnxwmSXWqN5g3rU7gMSZMRXnQpn7
	d55BG+fB2KPG+XcAb8JcxtVxqubL/eaR3DQJfKe2ZsnKkexyAPlLOWNFaBBbJcVC
	g+CfmQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8a6kn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:15:28 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f400b34631so100835785ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622128; x=1799226928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
        b=kr7eJson0iiuk74nH7FOcSinh2/JFzXPw0MSdhnTUj64NIFGk8QQmyR3/1ooPkUAh8
         URUDq43NwR67FamFWgcIwMjf89vmr9zTgfU9Ir6vv/LSZE/y2i7l6j4i0AiMJzfLuFOp
         iDZ6xSOHn5jjqE2MDX2XT7pkJ/mxgNVpUM4O9Rlp2a1p10Xjg8+STVny6D4JpXM+RRDk
         wGmxHmkEFv/0chmqPYld70NFP6tIoD2xMAQ7k10+ngLa1TI132dyzWy8pbiaa+ElkudT
         S3cA/2a4BDxMySkvZ3n880Nrs85NYr/vawqTKK9fpl+AMjckFLJSCtfkxaOKU+jPIOBq
         TZ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622128; x=1799226928;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdlXC3nPYgocb9j+R7cdvylqjQtWpfmhaE5tVhsZabw=;
        b=Z+1T3HYNhFdGwMhmCYGLRlGgdrSNfVlFv09y9MZm342hCJqCe0bifiX8MydXEKA3AC
         UQaCBfc9PRZinpXoUy1L1Rrr8S1ID8SdA0KTXKgbFHHb8bhS+cB1v22ImTr37586F2U6
         iTBd9fcPSl6X1FHq7fnT1ARIaWpOjw9XPLXEU7CVBGlt3p2OXUdfz5bky98u246i29cD
         JnlX5IRyHAw5dQ2xYyPnTb+wcF5kXuXH2HnxAlQl75laZMmqbwjCLAZJhy9PO+GWdpSr
         2lOR1QFofqjJoauoA2T018FTK+EzhAS+W1BfyPFQuMKCKqFDyyQLR8IrAy7jaPQIevua
         Yxxg==
X-Forwarded-Encrypted: i=1; AL+hErFqeoF8yo5BccXmMQrGv42658E6YShfKSzjL39eTgI2fDx6cymQDO1o7rPIFpRtBDPI6/da0DoJ+YoF7L6n@vger.kernel.org
X-Gm-Message-State: AB4q+uEVLzzaVaaFpFtqh/jQ0VnYvl26Vp6U6ch/EU9Sf9AoCv2vx+V7
	bL9OGzKzj4pEft5lQiyicsJ+OMvDCAxbFKQb27DsvisZxbbWeCHIEY7uWY6wzhu+QnaJExK4GyR
	ePkFpOJWigy5roHKswy7bFa1a6mybuGahmrw+Vg7mx6ctO5wVzPzSOaSfsfqzIb9ApLgD
X-Gm-Gg: AZFdTZcpfsfwKWlp5joJmo20HkqpScQEL7B2d5uTCBpgTgPlV3B2uTx9vZtnPSpBflx
	2OVS01fxHgZDtUWpHPXrbDr0F7aLWHmCP4c1RQvW1CXqeND9SIu0rU77lPB95VroyKXydzY+44n
	v+3YCqF5bR8i9D6aKWOR9Ee+DlLCpBKEFVMiXGVobtTCR3MYRs9ivzdDEaeCX7HUS66IYWmEHOt
	o0rmCLSct1Ph36EClEa2Yqk3HApEFaltQ9lsYh7yzd1kTQmgcqVBviDexbjxfRYkjHcfrv0A+R1
	FsbzHMlPA9QuDLJdeaE9g8o5CBxyhEA8V6G4eUTW3obZx+rJyBAtM3bHagNy3gtv+dlm66wn7Qu
	HKzjXLJhZHEHa1OxWqyPtfmRrGBAkD/VX6ZmhuZwO6K/znBbBLdJpPQczRbb5iHQmyVkJqhnUwU
	fKiWS+Je+9krXOQSM=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr22926202a91.49.1798622127817;
        Wed, 30 Dec 2026 01:15:27 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr22926183a91.49.1798622127279;
        Wed, 30 Dec 2026 01:15:27 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm34860463a91.2.2026.12.30.01.15.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:26 -0800 (PST)
Message-ID: <26548e89-dad8-432d-8d4b-b68364df9df5@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:23 +0530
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
Subject: Re: [PATCH v7 3/6] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-4-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290508@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290508@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXxttqcdWDZ2Ah
 OnMPBdmoLiT+wLP184UCrPTXhVWTqH56aHxeTnXodkILMTXCVG/3SL8h1r9kbYjF/9Sks7LuhK1
 ktd+/RdaZ0J6tyP3hEtwSyz68I0BRjXBSpJ+zION6D7w0PV+sYhs+/0xm/E3VTyXouswr/YgmeU
 zizVkmSjUrIZYp/yIAEF4PVqD02lAUV/qakgw/dJhaXrcuXZFtfCCQDj2uewqnll5AldjgDpbpW
 Gbh9b5u3FGg0d0qqT4GtKziXzFwmb22jrWFrhORxGqEbKHIc6nDYhEsiw/uc8m339LhrvWRiBRa
 6k/I/kmpy4c/LOc3ddTn2KAx3TZ8oAiCis0m1disbZfWLbRb9IgX9gwveMJ7JXtnDBSk262Rnho
 PGrS8d73i92H6BFG/SNv/VKWOvPDoWAxcbT/5ZdqnOdgTHxjGA1/CCmY1OY6N7iLYfD5GmwKsjz
 DUMeu3YxgGTjWkE4xUQ==
X-Proofpoint-ORIG-GUID: L8gZENJ82cMM7etx85gKlRrDLokBzQrt
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34cbb0 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=KgLFhj1lbkuSEzu9UogA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: L8gZENJ82cMM7etx85gKlRrDLokBzQrt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX/wK7MxWrNxGf
 jidY6il/RGOEU6rRw5LtzCJmI+fDasggwZ4XoZ9PK5w+shMxhrxtC3Qo/homisF175fUR+OCw+G
 MdmlLCDoA9vyQhjkB74F0dVEd/4bYWw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:37 pm, sashiko-bot@kernel.org wrote:

>>   		return ret;
> 
> [Severity: Medium]
> Can runtime resume actually recover qcom->state_lost after a failed system
> resume?
> 
> When dwc3_qcom_resume() fails in system resume, dwc3_qcom_pm_resume() returns
> early without clearing qcom->pm_suspended or calling dwc3_pm_resume().  The
> device stays RPM_ACTIVE with clocks off (and possibly in reset), so a later
> runtime or system suspend can access unclocked DWC3 registers.
> 
> If dwc3_qcom_runtime_resume() later runs, it resets the controller and clears
> qcom->state_lost, but dwc3_resume_common() skips dwc3_core_init_for_resume()
> on PMSG_AUTO_RESUME in host and OTG modes.  It also leaves qcom->pm_suspended
> set, so qcom_dwc3_resume_irq() ignores later wakeup interrupts.
> 

A failed glue resume is not recoverable, as in mainline; it is listed as 
a limitation in the cover letter. The recovery here covers a successful 
reset only.

>>   	return 0;
> 
> [Severity: High]
> Does dwc3_qcom_resume() miss restoring QSCRATCH_GENERAL_CFG after the reset
> on controllers with qcom,select-utmi-as-pipe-clk?
> 
> dwc3_qcom_probe() keeps ignore_pipe_clk in a local variable and only calls
> dwc3_qcom_select_utmi_clk() at probe time.  Power loss and the reset wipe
> PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW, leaving dwc3_core_init_for_resume()
> waiting on a nonexistent PIPE clock on high-speed-only controllers.
> 
> Saving ignore_pipe_clk in struct dwc3_qcom and calling
> dwc3_qcom_select_utmi_clk() after enabling clocks when qcom->state_lost is
> set would restore the mux before dwc3_pm_resume().
> 

Known. The restore is carried by Filippo Falezza's "usb: dwc3: qcom: 
Restore UTMI PIPE clock on resume" [1], which this series depends on 
(see the cover letter). It has to run after the reset added here. In the 
next version the SA8255P HS-only case is derived from phy-names rather 
than the property, so that patch needs to store the derived value.

[1] 
https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

Faisal
