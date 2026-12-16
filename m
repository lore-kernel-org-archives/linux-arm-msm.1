Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428625;
	b=AnQfyGM0JinNWZ1J0rD09jDq6tJcYip8ZUmSm9i+0QTzQMpaSiPl+jhCqplmPmEfMb4W
	 gBwQ90uVAqfkElrFW4L4/WtTweNRMfYt2Yax3x1bgamZC+oALJ6rK0AXyy8YeisIShVQx
	 zmA+mXF+vKr1UAbk+SB2L488BPVsvYe19pHIThdvNMFntMKNcmgP8qmVPurSbH5iufZxT
	 rHVwkqQWdToLQxjNL54w26OhmknqUwsn61gGwXkM2JqRhXT5hM9GgtiBBrbxFIBqpiqYg
	 gtnaM+GuxTO0NbRJD76TmaY22NH4d7yYrqSVtbXr/1jd4U4AdFXTBISLCQNBox22MAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428625;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=;
	b=1N724sADv+TC6e5hb4wkH0czYoGuYTskfJI5zJGs6yU9hRqqd7jZkCKvB4ygNWhaFm8t
	 yxhzpO3vqpm1pa3zMNG9SO3QvgSTNHjfpe+gLgkxUK4nGeDfXcK+nqfAH6yOV4FWyHYws
	 7PuD9ORbXANa9owYsc4pmnRXvhaG/hIRJQYWkxUreDt03mfipTRJ90cNtp2oV5/IbffV3
	 +Dplsu8iONmFU3yGurJd0jK8n2e8OyRonXuAZeyb+tiBEv/vjiD7l1WoF92a+WLEXbogG
	 Pt/g+X4CdNNc3UCJswkDdARiiZUd/3GwLK/MVYgWOQDWTo9T9bgZWF4sKv8X8Yrqndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ctn2HQTb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPzNx0ah;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEB2606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEB2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ctn2HQTb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPzNx0ah
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbNiW2030888
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:43:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=; b=Ctn2HQTbjvlUeBZt
	zrMgOZDfRG3VrQa04zdG4mrUlWxovaCnqCfnnemaB435No+ckNyw4v1wLYmXH12F
	FFWgMg85k/eRANjo+96rjlQrBVxmcc4n9D9sjwy5717DwGASfK1rkYBPC1Bi9Bwm
	ctW+UQfSmfRfjlGYDmcY/ResQSFdCUnHr/WLCcd/wz9flpC8rdrsozBrSCltWVUM
	p2nbcssCq+vubKJgI1DgUq68zO01nsFfSsdvhhlKdV6flLxyZLm1gxcY5YjtNggg
	4u/QJ2Rj8ao92l/SKGIznqmbteUH6XwTCphkydlHhsY4v+KbWh3ql1DkuRHME1Sx
	RYGbuw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjqat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:43:44 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0d0fe0851so3770135ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428624; x=1798033424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=;
        b=HPzNx0ahf8FMp60bEU6S7yYBvtQVllr0KVw/ckbfW9HDLHmhAcWSzT2FtGp9GGs2IX
         XG7gzzHihwj4WZwBIVyNw0S7ECorkSRUMkNUk6yHGMhxcQgttV+5SZunKTYV6mZX51Fg
         5UTcFyvIWoov18LxfQwGOpdwuNEgbc8J+xYG2N8szgCl3MKqPWFQEtYsdBtUcT2c7mOj
         UX9XP06mVvyYzdcF02PzvpZHJnSq/39XS4ylMT6E7b0GsyoZWpGlSm1ZGcpimJrmVydg
         QM40mJK5564Hy+9M8WJwfoXas3KNGAgI4hVeu6uclbxb7RUBYk8pnVuMIcEXhfPnIH0C
         XnBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428624; x=1798033424;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=;
        b=ltrNz7C9T2zqIuEZtOUwmrXtW58QNEIv/LEI4vodarpKSa942pjbbKUbJ+Y+kvbRaF
         OxKBbYBJTybhCeXL4xdVPJ8eBKM6/iJFsJ1SZVV3MKwteX3mSCfFQ3u5b7lqeDFiUrm0
         WFE6lcj/fgJMg76+D83RB+zeCIxqLeQmd4lL/FM0RKPSk6TI1FWVjnKLtyEEGIAFNRSd
         /M5waIqBGyi+Y/7FsJR2LFvh/KycIuZL8YW/MB4RAdLiRXhDB6A1oFO+FapUuG/MJbby
         QWDDB63WP3uDjbDDZhiihdywxyMpC4UuY74B2/dz1Urg5jdGxtr1gwUDYOaHLF+74yN2
         024Q==
X-Gm-Message-State: AB4q+uEEWPaBpRxEH0LG239JvHI3Ct//OhZlHuwLHFX2I4YXI9naYfPN
	kARMZWb/ojuZ/yNogZx5WGUar92PgpeTvbE7sv848SQyUjkWakod487ZCQiinoFPvSu4p04JgkW
	qynm6knv2NpHwfcWGIbOFO/HlSpZdI3tr97YB4zpxFUe1IkWQQvhjPNOP0uJXGQ9Bd2Tz
X-Gm-Gg: AZFdTZfQyadbW0C2DTUG2UdRmhs8xjUDX4ITU6CgcB1xPKMrmhcArefpWdjvsLbB887
	osKQLIP6KwKVKydL4lujevTdn9FdaHpKRbhnjZjni0zjgTfRIoInDE677MaitOgdmC9+XkDKa7n
	+SCcsR66OvwGjxQ/bPJNSKt+C8YgCyxAztbTurL9v+Bbemclb62bLHHQkpmzG7dqNQrYi2DJKyp
	WEyId3+LqF+l+araprEd53MhufgSjluKgr3OQ4Jarr3PsdXv6Mw0zaj6d2hg+uvUoafph714Omk
	33U0+fFwoJZNoSmel0yyas/tzsC8dhY7Qu/+TpHxvTO4A657M1/EpjovmDm+lrrsnkBVtcysZPM
	vrzHoiZrvSoIygkcOWhA9t60JgiK2OmRu2YNbqsogg4ZZCXwvLy1DBQ2QuMfbQuKGuvyxi76Qus
	H6kd3UkTWRdXr14guiH0cNGAGXnE/Z8oYFacRLGxhGpHSe0PuwMYeCcb4OTHE7xE3arrYk6x6ru
	SY=
X-Received: by 2002:a17:903:2cf:b0:2dd:b95a:e1db with SMTP id d9443c01a7336-2f51f245806mr39749775ad.3.1797428623813;
        Wed, 16 Dec 2026 05:43:43 -0800 (PST)
X-Received: by 2002:a17:903:2cf:b0:2dd:b95a:e1db with SMTP id d9443c01a7336-2f51f245806mr39749175ad.3.1797428623247;
        Wed, 16 Dec 2026 05:43:43 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba4d97sm47623305ad.52.2026.12.16.05.43.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:43:42 -0800 (PST)
Message-ID: <40820567-6b02-4060-b161-e2017e5227c6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:13:37 +0530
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
Subject: Re: [PATCH 4/7] arm64: dts: qcom: monaco: Move pinctrl states into
 monaco-embedded.dtsi
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-4-39a5230075c0@oss.qualcomm.com>
 <34d91dae-214f-4937-baac-c64d2ad766cf@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <34d91dae-214f-4937-baac-c64d2ad766cf@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: RNtsv7V477BC0M1246s1hsJIREeVcpUZ
X-Proofpoint-ORIG-GUID: RNtsv7V477BC0M1246s1hsJIREeVcpUZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX08PPSJy1IzKg
 U7iDGiHG4gD41XY+oGSiWkMCLBLNnN55T3hAWufxhTUisR5zJgdvTs45+Ip5mkfSuZ+s2RHXn77
 bsimopl+867XvD7R6mJpb5+2FK7rwcY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX75B/6JE8un1U
 r49Ya+CiQ9g5BL2mH3oDqHtlZhe7OcFV7lmwVtzkePUWB2dUE41UNLkpJBQYCbGBSD83ckHxrRd
 HykjIn9MVSTDIwJD6c/Trn8DJ8Tt/Tj1yTw8OdybW/96DHAjA+XtJhkW9FmDBfMnn2ut8bwDjHP
 t8qmyahB5HU5EOADzB0rN1zvztGlyiS+6tWYn5S0vVmx3BqKSOGvmCWAfD49pvNMGEC7z+PRVB/
 dsZOSW+C4KL+Get9dFDZkBme1we64XBLE1ev8L4kz/cYTkXQjEQL/M2Hi1M5u5Z+HZopV10cb7+
 v8vbBVdMgamNLyNVPUS16u4m85xobFgSXi4eOtvYtqLdHuhE530xM7ao3xNw82uYstjKZyMRCW/
 lK70phpK3YJOVPngVnwIu6KRu8hbWcHe/a09kk0h2yMfpXkswPnDZTtq0XKwQGLeNKYEEBbVDcI
 X/woOStpzox13wTPVcg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b229590 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=QCeKszHkVpQPmCEfrlQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 1:31 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> monaco.dtsi is going to be the base device tree shared by both Monaco
>> variants. Move the pinctrl states into monaco-embedded.dtsi, as only the
>> Embedded variant uses them.
> 
> Why? Explain reasons behind.
> 
The SA7255P DT has no pinctrl properties and no pin states at all, and
the LPASS pin controller is disabled there, so none of these pin states
is used on SA7255P. They are used only on QCS8300, by the QCS8300
boards, and by nodes whose pinctrl properties move to
monaco-embedded.dtsi in the next patch. I will explain this in the
commit message.

>>
>> No functional change.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/monaco-embedded.dtsi | 990 ++++++++++++++++++++++++++
>>  arch/arm64/boot/dts/qcom/monaco.dtsi          | 986 -------------------------
>>  2 files changed, 990 insertions(+), 986 deletions(-)
> 
> 
> So you previous commit was complete no-op. Don't do such commits. The
> point is not to create as much as empty commits (non-functional) as
> possible.
> 
Ack, responded in this regards to 3/7.
> Use proper format patch arguments to detect the rename.
> 
Ack.

Thanks,
Ninad
> Best regards,
> Krzysztof

