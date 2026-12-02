Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216005;
	b=tegn1JjEut9Ya9vrH5veLcmF62TQhOOoRw02nLHmFJGoRJQ96PggLCJNR+Lmu8l4Qt/y
	 oXiU5kR0S+8PDNtvi1eAjtj7dRw/Z8b2q0xaQ8kuTjbtALGvJWN6S3rjSbYPEJ4B7an50
	 i6d6kofahU7XLelTR+PLyNhDRbVtFa/mQn9sKyWrv6SwJ4FdbeIoVK1wRdlv2SkfpeuAp
	 NtqP9MBG/GsRmn6jHBv665gp9xdk8lJ753rEifE76pqHfmH1Fcje0Lyi0aqdwYBTs0p+o
	 0Hcm9ujhio8icycZiV/KhG4JNVl/Omsi8FFGbca0GeEJopbHtlaolKHCLaidxAiL8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XutZ+ZQkVF7aLy77biO/T8bUzZ/bLHdU3vRFiDZYMPU=;
	b=ZfpaIsXMUsRLncz01P6zzgTPR3KaW2ypACBy886ynqQHPoU01uV+QnHx1XLuY869w+FG
	 gK3t8inOqYi2BSYdJSqPdJ3eqtI2wPDwGsg/ODkNfQzcFxk6uI2sOu7EFcYzOj4yBdAyq
	 lwW0qB0bTXi50nId1IjyPUAphqVRWOVke86SnTbDfgWPvZjO6ETsCvFxqQ/6FfcSOdEcH
	 mWr2rpgjjCDe33JD8cadYEVxB+MbVL6kT0JKzNdpAeX0RTXEqND2rcyLWQhsNRCaMh854
	 8GCV1cMso8irgr1UgjCmeytPz/lAIcwo38PP78UYRfqZlZVx8tEfUmnXcq1cBA+n2+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QJM106DP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=axSivD30;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C11606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C11606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QJM106DP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=axSivD30
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BT0l92201456
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:53:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XutZ+ZQkVF7aLy77biO/T8bUzZ/bLHdU3vRFiDZYMPU=; b=QJM106DPKV0DQPwx
	ibcIhfQ3okcE6W/kUqRUdXpLZIb247cz2Ivu952o4zu5ouE8SOp+CbTYk4Zags/v
	fc46QX0qjySbh2SPOoBHDb6MgxGM6qRidd/vFBdmFr2nvxWM4M6evYfypcXNUrwp
	S772ky08IAwc4iDio5d/r3yokW9GcMDVhR00pSotqhcn+08WF1XKROMHoIJz7gw8
	R1PY8/CdwY7nuD4BERbE5CNFn30aIVGQJtabgMzwboocFZi3YzF2kBUS3IQlzFj2
	hRfhYo7anxdL/X56GadM+rZdR/+208jTEPlxxpjknzBQgI+9bpsRd/g4pqMUWraP
	//I+lA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jw78-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:53:23 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so93195985ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796216003; x=1796820803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XutZ+ZQkVF7aLy77biO/T8bUzZ/bLHdU3vRFiDZYMPU=;
        b=axSivD30G9vbmHSfP8SKU08jMYP+5dL5V3DmTKVTDM4bvroouF6yvacFLRcwnLmudJ
         8uIc0xAlODHVSk2A3rDZTq8YvxV+zaE4uJ7GDbQYSVvUe6qVxxSAUdVZ1BAiVFNt1afk
         YOwTGomHlYwdkWt+PlGvmwKDuxdvWKTGxjTwwKvGool3PE8ZYb3l9tE+aoKnc3bAM/H1
         oskrue89QVKj/mNWq7ocfi6YexMFI/v6JQ7u4QWoqkhuWryGhCm3UVmAdy5yQcrjtdJK
         UdzNRwQopOJZ/7USWtK6LMdTYl5yesTsAVX4tFda8EQjpjVEOrtNfOSUPfB6ZErmNTnE
         05Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216003; x=1796820803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XutZ+ZQkVF7aLy77biO/T8bUzZ/bLHdU3vRFiDZYMPU=;
        b=0LQIvgjIin2sSRMT5GRfq51rh/eHdPO+gdKiWLrLDFA/0bAEIXsd22UFF7FeOkyHG+
         IMXUEPfeBhY2hARulBVqx8qkjBVZieKF2Fqp3TxllsZRbEsxBEG5KzLgUdN00LsZlWIx
         4KC+ayVOzlOYNQSzTynBEXpvlkY0Q5f6V4Y5YRzZ24k0JvnLxyKLiuPlVprG6ldxaj91
         3iLKUfietEUXwnBHyOQNvs6OSA1iYJw20zYBKeZOTlBQiwf3jkYtzX37G116Tr53KnyP
         78pv9VdFg0Zfk+a2/WcHTs8ie9c2gS1S6AGG+ExG8y+X+HKGnAyFPWA9hMDK3ekzOum9
         9Ayw==
X-Gm-Message-State: APuU4Z+N8zDBtY/mz7+i9VAiaGbKUNdnQk6VFiMd7fm1J3wkR2o3g+hf
	zVOvgS3/sRrju/Vly3o93f04bvpBICBoI71m1xdm/SBgVyHbw/K56BG/JIozpi1yGZ2jwv6OO9+
	u01biLv7SEQlFFXXNPatWs9huwtow/HhbMWfYDPs2EUYi+uCrSYDa7GsZDduygL34/vUA
X-Gm-Gg: AZFdTZdmFaWyMDfjBtPzJC6NbHxRhp37GL8u/vKWGsPyMjBP2zLsIzlf8n/JNGmv00o
	d+ps/xLgL6/dUqLeme0c4RG8g/bYe4F14WmOFWa5LkPL60C+3mP5ucr5MdVqoOo51RLoIKUXIv4
	//aH7SiMsQQWelJvzreqDBHujx0+p9NXKO40CA1sLQWan0xMLxgwtVa84r3B8yhCmhtD8c11hOJ
	Fmxr3JNhzC4NaFmsVJ+REkskHo7i8WP2esLgFtoclfJVO02g+yD6FZBPo1Ew0rLZye67u/taPi7
	5phC1dNLuVpTw1A/n/W6TjZjR9+ntti8xAiftbcIntIllLV0GtBkTpkp4qcAALHoUf9prBPK5/j
	tPLCSBct/QObSJ1nyMNSgKvLujg3vs2ima2Nj++7VbH5i0/GoaMKARCVmV28oELOPjoOuBcMLzT
	s=
X-Received: by 2002:a17:902:f708:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f03f1ec76fmr406964045ad.25.1796216002614;
        Wed, 02 Dec 2026 04:53:22 -0800 (PST)
X-Received: by 2002:a17:902:f708:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f03f1ec76fmr406963745ad.25.1796216002117;
        Wed, 02 Dec 2026 04:53:22 -0800 (PST)
Received: from [10.239.97.158] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dbe86sm201569465ad.32.2026.12.02.04.53.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:53:21 -0800 (PST)
Message-ID: <4693c25b-15ec-4f1e-91ae-d462e78151fd@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 20:53:14 +0800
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
Subject: Re: [PATCH v1] Bluetooth: hci_qca: Wait for baudrate change event on
 WCN6750/6855/7850/QCC2072
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann
 <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, chejiang@qti.qualcomm.com,
        quic_chezhou@quicinc.com, wei.deng@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>
References: <20261202110933.2986272-1-shuai.zhang@oss.qualcomm.com>
 <a559fcb8-481c-40e9-aad1-c99034a88a5b@oss.qualcomm.com>
Content-Language: en-US
From: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
In-Reply-To: <a559fcb8-481c-40e9-aad1-c99034a88a5b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b1014c3 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=A-N0-C0XlEn8mUo205MA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: w7X6P9dHjbj1Tu9Tk6ky7pAK4yc3E6XR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX9MYNXEpe70cx
 dlBOHh4v8yAR0Zkfc08+70NNRaGXkIiIs/zUBwm0BVWgntt1mD/GiLaH4FE67uCf6JjXYoYdk3t
 jswWlaBrGRmQL7FyAheMSCLQM39IS8k=
X-Proofpoint-ORIG-GUID: w7X6P9dHjbj1Tu9Tk6ky7pAK4yc3E6XR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfXzdbHTr4j6Pnx
 X34lpC5CRWOyYPyHxyvp38yATRwwYR0mIemEAgd0GHJr4yVC71iVQHp50EcQ0NiMcSWtqBZ3RuA
 aXahR9v+44HyD5qYbxjxJ6L1wdVsJSSPHibQiRMj9urlhxc0iN23mULfq2fDZ7Krhe/wp8x5TiR
 9P4ReNvGHUO7b/QGt52Xur8k0jsTZXYxHYp47ybM07Ibsy+MhvL0Wh5XMRksPlc/liHb2kYNCiG
 SMT8rfi/60yaB7wYOO8hEfDay4mkGtk74b63aX1JYHZxUQYlvcRo+pyWpTrIt/DX9/BqsGIP3sW
 2rEjfyIWH+/61XLY+8+lpQQZQ6f+O2OBlcAnTE1w58sDOXRggaagSEYBJAUQ3amP5mTgFaE9x7U
 y0FSLQps1nzo3ewp3zalvIZw9FqNb9Gp8/Nvn5VbdGdpo9fL5YfmaSkKtLVjzZwkBC4nQVg824M
 MWyP6mIoa4Fjq4/StIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020051

Hi Konrad

On 12/2/2026 7:11 PM, Konrad Dybcio wrote:
> On 12/2/26 12:09 PM, Shuai Zhang wrote:
>> The baudrate change command (0xfc48) is written straight to the UART, so
>> the HCI core does not track it. WCN6750, WCN6855, WCN7850 and QCC2072
>> answer it with a Command Complete event. The event arrives while the
>> first firmware download command is pending and ends up as:
>>
>>    Bluetooth: hci0: unexpected event for opcode 0xfc48
>>
>> Handle these SoCs like WCN3988/WCN3990: drop the event in
>> qca_recv_event() and wait for it in qca_set_speed().
>>
>> Getting the event also confirms that the controller really switched to
>> the new baudrate. Without the wait, a mismatch between host and
>> controller only shows up later as a firmware download timeout.
>>
>> Signed-off-by: Cheng Jiang <cheng.jiang@oss.qualcomm.com>
>> Signed-off-by: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
> The tags are suspicious - is Cheng the owner? Or is a
> co-developed-by missing?
>
> Konrad


I’ll add the Co-developed-by tag for cheng.

Thanks,

Shuai

>
