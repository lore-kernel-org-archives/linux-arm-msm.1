Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799828;
	b=KrNyGSuEI8dzXOrPlbRF8IBqS/Xdaakvwpcut6vnesyeo209cKEPZzSe7p8Oz9W9a1yt
	 E/V0GSTZgv+YfpIP4k1AumV57rr8pN+/PvG9aUAWzXHhOKSQ5ktSbbl6dd8mObujTLv8u
	 c2sicZSt85ikVBJT/m6p9Iyo6lGe9I2DufZQkl4x74l5s4LE8wyy9fxdqvhM/2+hsXcSX
	 o6gHyrn8vlLIgOi1qGgvtRUR7k+bX29KL3sAoRKXnPADSDG18ttkVioKomdqd0dpW9v/z
	 Q5nguk8b+m9sbZjNCrgxBoqrDiz8wVoCF7jAXJXPuvVDCNndhP2cf2ooZMFkBng4lDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=;
	b=3gX8RTpI9ZkesreXanuBu7dUm6NgerymK1l6j9o9uYAnUUYt/T06IDp55hssaLpZCh6s
	 2M/B1QL5F85thXGjr3b0j8RR5SYJHJEw9UCsr+UpxJJzBOe3Gi4xW1rdAoLk6mPmG1b6c
	 vDYP1ydLrbZdycVJMK4ZtsXms0Ziccaf8qo4ROkmxQmeCKYjlxEUHLDhWFkIoE407bkIi
	 CroR6+pTommkP9KeSrLRFj1uWWGwx77BHTd9LDToOeg5bDoUYB+Lo0guOfj0W9zZm9tH4
	 bF4IIEkPYctb70PzhxutmudnQVh5/tVdvUsq3IiK4mHzxg/1A7lRD1XvHLRgR0znWRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUI5X0Rp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JFVWTCP5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0746606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0746606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUI5X0Rp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JFVWTCP5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xNKt1092349
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 07:03:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=; b=KUI5X0RpnL1579TX
	PQ5+Fwogxzk7nS4DkAkGeXnkfaBN4DE1pBpHtsBVeyAGAHmkgZ8C9WiH+6ucPrLA
	QRK4d9e3kJb5lBvgqRWsJx30c6psc+iqOsgT8Md05MlFdYckyPmMzWLQmWa5/Mj7
	y2QAyw40axdS+PgIP4/D+a7eBkCSk6kIZWLAjcKYjFqMr23NqLSUp1dXaFuUhV7N
	r2aotNzlhiuNjt7HfHcTJWnAVHOC4MMMzeTKBoBDSiH0jx7V5FZ/CO5Ydj/WJeLp
	jotya/9Z/Xndfp2fjBugDhX8byijQPBztbkrpHFagXEcggRtCxJ2rDyqBNH902A2
	T1WMPg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcgxvw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:03:46 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so628617a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799826; x=1797404626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=;
        b=JFVWTCP5wuvAWdLFYreMtzBH3EhBUOtqIoxEzwVoerg6KiOTfoUsqYIsgdJArwXhIh
         03pmoMpgR+byUaO6cMDio8/R8GL8zutGWGeOip1zeZ5/VcrXuinHOgRULFMz/q4fLb5e
         F2I8GHO6cTZkR41p7JxRyJq2RUwBvnKGw4NIT6zq9pe1xB1jzx3efm/9njw9fzBq9vD/
         m4DJq6JSi/7evXnDNWvTyF6hh4JKzXmoUgSQ88cZ1cULe0VHZLvdVzZ7V8W6HptqvnPJ
         WMpCDg7gK+rfOmzO8QmBnV+BT9V/Sq8vSqhMB3cQypoS6O05xjEgx/BwYJYSpGODjOLD
         xF5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799826; x=1797404626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=;
        b=OygBjLXneFKWVrTedaMhdKhanhJl8CR4wLzfN6sLhtUxhx0UAkNIR3+kT4pE0LeAXZ
         RiZYwO7aCvu+JFpddQxqju4tfJbMsX/iXciJKKiVuuz10hddMeSxU891+BiwxrDt6Jpl
         4grV7nmlFJMorwkJ6BMtAIpz9IjDLv9rahUlLG6YXFwIv4bZFBk0nzEZe+2PIG+OycA7
         Wfnhv+7EB1qD2mZtsSC0lWzHMA27ZVCQlebfHseLBtJ6Ef+oPc2WooRsFnW46glJd+bR
         xoXh990KfM8CMtz0B77X911RQYmPQC7Wawb5kgS45VK5oHE+LEAIirZETvZ+4Am0KQvo
         dJjQ==
X-Gm-Message-State: AB4q+uHxkd+1VRW9MuzwhVChTGzuL0p73cwyYaVuBhP6LZTFNQuQLCk1
	INWCQ93JO+qpb/v6VpyNqprYpQvcBgDWLDqr+K7mtEIym/gsj5o1RjFB70uymYfgX8EMhKHgpq9
	dePPoduxnlPaIEKxc/g6+kFxHUzJ+VQeIaOEqSpBzTWGi8j6wrziuanzQynlXQkaCI1GL
X-Gm-Gg: AZFdTZeSkfv6YJBhZHrF+P1hxBCylvZP4mDymjGLyLlWAE51pBvkMiaM7Apj3r8zWMD
	SFw4gQJsLW06GEGi+Uvyu0u/ZvpMBPPm6Dx5EupNukJfEhIEuprJARzKLYtrGOPc6YIZB/uTpgf
	oCO7N2gJPaeXJ4Qrjg3P0irJU4wklovAUWac9AKpYjMin1sor0F6bPQWuvVRtULH8j62Qtom8DM
	HnH3MwuWgxXfDkqPLY7dAPAjYZ/Of9qrtj6406MwYPgUWYtjrGWJAE/MNVAfRs/HNHPlqQ1BLim
	VXq0QRXlSUkw2c4a7pqYyK4/QjV5e9Lc8SbcT/PYdHLayTpXkQ9Q5NiX0fUicFqtEp6wI8wy7dg
	O74uA5kIa+k0R1JYYEHljda+Bhr5GaEICV9to4xmlg6gGq+FCCgXO1EvOoslEc2E5vzLXOjxcgA
	==
X-Received: by 2002:a17:90b:4c52:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b86f3d13a2mr2267201a91.35.1796799825624;
        Tue, 08 Dec 2026 23:03:45 -0800 (PST)
X-Received: by 2002:a17:90b:4c52:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b86f3d13a2mr2267170a91.35.1796799825148;
        Tue, 08 Dec 2026 23:03:45 -0800 (PST)
Received: from [10.204.78.80] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm808416a91.4.2026.12.08.23.03.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:03:44 -0800 (PST)
Message-ID: <1a0b5d95-3d48-43b7-a0be-2f7522ea839f@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 12:33:38 +0530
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
Subject: Re: [PATCH] drm/msm/dp: Skip IRQ_HPD handling when PHY is off
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        robin.clark@oss.qualcomm.com, lumag@kernel.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_riteshk@quicinc.com, quic_vproddut@quicinc.com,
        quic_mkuntuma@quicinc.com, mahadevan.p@oss.qualcomm.com,
        saurabh.anand@oss.qualcomm.com, yongxing.mou@oss.qualcomm.com
References: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
 <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Content-Language: en-US
From: Naidu Nama <naidu.nama@oss.qualcomm.com>
In-Reply-To: <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: VbLEqVHs7n78AeNDSQFNiQu4ohaN6XE5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX2w8nY6IwAD/F
 TE6XKa27zyd6z0ik2N3jA8IrZBnXVxvnAvW/CwKG0xRdkBoRldm+7NIM77z7wSrsSABs0SxWaGe
 5YUNlJWNZUl4Jnmau8c20YWyd54OL1A=
X-Proofpoint-GUID: VbLEqVHs7n78AeNDSQFNiQu4ohaN6XE5
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b18fd52 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=ZOSiu7E6OmFIafZOK2AA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX11AFtXXC6oEj
 KMx0+FVeRQMp6sOe0/+6stT/xKH3WMfmq7Cx4SLQAvWsbYIC6rivwQOXhIre0TqkAsuFa/bGtDg
 nQVfjIZCkEzCAMlEVsc8ogO/DTBYeyIOPaMTnFO7p3EeZzFEgDYB5B0WkSWc7shWpqQUYE0up8H
 84cRgvS+TBSPZsgBgLgf9MQBPxzHT0ZTXgq77ha/yzqDL2JaGvB9gCwGXxPuwTcYBatd2p0m8kX
 VzNaGQZNtdHOvLTY4lL2YfAfI/eXSY+QLiM1TyMWzetETVKo9839vNJ6GkMGKVBpmsF4CHcZlpv
 1LuQ9IbD6URtcYAIRtX5rIRjZ8Ie6dv/SUoP16XzZYN71cFhuAXxN+O8FHzmjjpJTHSDQh96qcJ
 9ygJsRxe5+yOK/SwUuBqAyEkvi8HzTnaD1XYRbMAeP6H1iOwtcPs2v8Kz4TYWayQQNpPTVin/CE
 Fq9xJRdYno8PQotAgvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024


On 07-12-2026 18:26, Konrad Dybcio wrote:
> On 11/27/26 8:20 AM, naidu nama wrote:
>> When DP is plugged, IRQ_HPD is delivered when PHY is in uninitialized
>> state, In this case avoid runtime-resuming the controller and
>> attempting AUX access for an already-plugged, while the
>> PHY is uninitialized state.
> I'm having trouble parsing this. I think I understand what you
> mean, but I think the message can use some more clarity.
>
> Also, sashiko has a number of concerns
>
> https://sashiko.dev/#/patchset/20261127072055.2144407-1-naidu.nama@oss.qualcomm.com

I will address the commit message and sashiko concern in next version.

> Konrad
