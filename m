Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502355;
	b=xsMTPszV3wlrqoohw8GzsQ7PZJnll4T8ESuX/hgD6mrGsS6A6Qh9DhMGze/VfR1NMg2q
	 L9Cu64c6OpQALAmOFo8mYA9a6mZ7Ee2nv5DX0TKmkA2/PRMHWlxHp3M7+f7PEHxRCscM5
	 vli2sB6KeXPKn+on5zsEAmDOB1+zC6bKbQ0gra4Hl37KMg4dWlXTBKpxY/lx8fIk1MAhc
	 j/IqQdEeX/iQPBifN0dfE9g7s118gchc69BkGULXxFkkyKHGXzs/pNhP8f2M6lmWwxhHQ
	 x+t09DzunXmW5BXvSLHPNWPkUVngpG19/kTneUm9zpeNZBnYbirXcZqkRiqV3TkmgPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=;
	b=3d8OmcHHalyW5UuLqM9mQ1P5E0GyzpcMjd13HoyAMWfnaeCF61Y0bUBQIlCy0dsA0fvx
	 21tooeWzt0HptwXSZ+k1eGqLNSNA2pe94rPmBLF/2ok41/eoOcGm8FukMA3dMK19Ev5q7
	 oDKTpERyLyxxTo3anhtAw38iPoBV34bbs3Dlb1qqdQyneSMfqoq4/2Jh/9n26HyhoNlTB
	 h/Ly4yb6ibiiop9YEJ44aWFo16XeG+NCiYuuECP3LBYtROiLIbl2uXY2VHi3d5qtZqBgI
	 8IHJ20RMgjSMRxRcfAYTdpE5J6/EZIw7vKwXGBJV7nW2RSnspub8wjpDvdPDM1YXWTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Fy+/WO08";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahQLGZZn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB4D606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB4D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fy+/WO08;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahQLGZZn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9NLQk173029
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:12:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=; b=Fy+/WO08JjiWiqZT
	G2vXHukfy2nYMBDcRAuWlrj8zAe2hQ258yfgie5h5MG96YCKx5IwBPSUPWMM/uoc
	FPPR6KqH+7jV3auFyguA0B+KoM3Seuybf2FiKlrqMp0sXnuJ0DWsiV9qvUtIOkWt
	dzSnq0XJaHunnk5MiKbzjkN9TcqLSDwVXZmy835C8/Dvy6gdfz+MbiamAx5IgrVp
	qrWZiEbgvh4zdc2ZJRxnUJK/kHRIihoweIqO4OAfGwkvW+VHAYPugnf8Xu+0g8e6
	fBOgwScEq5fiNHnsIeOmCBsW+1dxmU7J+tnWT5f9wQ8xC1IxDp5x75TGQ7KKs1xu
	i1CQcg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rn3x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:12:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso1305131cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502353; x=1798107153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=;
        b=ahQLGZZnSy+f75lDCB/9mGLlwKbJ5hnSt1jxQMDgt7jtmm/Yqoid+y/O44Y2gBdd2s
         sHzRMuMe5KccH5h25aROa4yWUFwc0gF3YstbsGB+dLdSKuBa/tIF4Y45evk+bG8qFyI7
         FrD7l4diOPrHhV3zQRbLuZEE6KTn1tF5jlul1S2ruviIPEXuegxUBBIfRfl8svKbOhzg
         MSCpECEZqKN3iXRApPLklespZ6cyAbszAQBldJPySsCYCoMFr1Y0nyWqMdg7wsyZMaQt
         KFSmZkQNzo0jwb7M2VJXTyQQhVkGQYU7RpLKOEbmmk37XgOGBHg/js7tJQ0z42JLK38T
         H7Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502353; x=1798107153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/0M/OZjgGXcU4AxOdYSkX9hU55P7KhVOcHj82XE5mw=;
        b=wyMy7wtAb1cHHlcywnyl2AFTPI05f/1F8SS7nTtUhdLTZoxBE7dL+e3MjQJq7YRSMM
         Oxu7FzepHSiaqV3UpWxnaHv5WF4rlTpUxujN5ORzDx1yFbFmUXnleZhe4V/hz0mLGkqb
         5aFrpG5oLh2GKtMQekRD4H94sbjdRHfXTvF5Rwuj/jDGp43EKMILrigr9IBEp5jUx5jk
         K1+N2DbxJy/OlFt7dhtPbbowSQcUzi2kAIoW7EBurCqigQ3o4d6dkXc/3BefReX/063p
         Gv3htKta6ObMs2T71w5LYJCXjBGyJp4i3OolalxrOX1twsH6487XyJXbCpLut0p8/9MR
         PCew==
X-Forwarded-Encrypted: i=1; AL+hErEwUjiAXBl+5bWOxT6PQSNef5SwrCoDKsk8CwzdnK99ZL+xuhd9cwStztgUCf7MIwZUmIU78Zj9+RZCZdux@vger.kernel.org
X-Gm-Message-State: AB4q+uHum59Rcx4MgV+fcIdW/6AZ5WbZYAi+VNkkzrQrByJ4mJ/hbR5p
	ebSrqCQ1Y6nTagzDawIDXrSKDoCJotgR6nhyzYkduc7zviJwOLpBx/BI1KG98a3K3kJRQ/nhzfr
	xA6WzYYY+Yilte4/hD5UGbefZLscAro982AfXWL+U+SMB+4gsM2Flc6DVAliMbM49bJTF
X-Gm-Gg: AZFdTZeHHBmApVaVl8kuy2DdLi00NU89kqvMmzSB5pCaMKIrwp/32NyBWqLkSkDuTmu
	C2VZ9gCJTgpOHgCTwydHtz13oYBDphAU+KpEDBuHoYLP9Y7hFaTPd1a69QdElGvV5HPj/9TQp8Q
	PMUmsDvZ9Q2m/meFk3tYL5FUa15RBLizmDW4k0+IWGbp0ZdyAoG0RxmT/0CQfinK5kFdZcliryg
	pSSAW1Br7pHSMEqT6sfDD9HTo53pnipbU8nG7+bYRYsNo8yc4nPZG76yOjGo0Z4tCIjEEBLbhIU
	V1NYqmUQqIIOSpIYpGLuHgDX51ZS4d24toDv1f8VftVx+Gq6uoXr5fmFYyqpoVo9yz7pW20QwX+
	y0DOOwSRnWMagB5O8CJqU7n6ir3USIySSBnWEN1CP8ZGiF2A9bynPf93o5nJvzYNb6F9B6OM9/Q
	Ake44c7Q==
X-Received: by 2002:a05:620a:398c:b0:94e:49e3:9f2a with SMTP id af79cd13be357-94f0e97fac9mr186606085a.1.1797502353422;
        Thu, 17 Dec 2026 02:12:33 -0800 (PST)
X-Received: by 2002:a05:620a:398c:b0:94e:49e3:9f2a with SMTP id af79cd13be357-94f0e97fac9mr186601385a.1.1797502352748;
        Thu, 17 Dec 2026 02:12:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2663385a12.20.2026.12.17.02.12.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:12:32 -0800 (PST)
Message-ID: <53c9e29c-d561-4e4b-9da2-c8e2f2085ce5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:12:30 +0100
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
Subject: Re: [PATCH v7 2/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Jeff Roach <jeff.roach0@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207133341.6866-1-jeff.roach0@gmail.com>
 <20261207133341.6866-3-jeff.roach0@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207133341.6866-3-jeff.roach0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: sSu1TlP2tC8NX5-K_DT_-dSUO9-6zxNR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXybCkOxVWJs6N
 RZCRm9U1FglyV8V3ay3HKZ76Z37oh7+NaCZbyA4uYLFpj71uhbx7yq4zTsSSw5d+Z11ZZiYSdPR
 xPWxFu0eru3akouwU6PSiB8c7n8xZjs=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23b592 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=MnevhTvgH1cmTkAC0FMA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX87c220+bpSoR
 mRGO9/IGHzIcikUJ0atEOcEuey6BJ6UFzaQ5YQ9T22UfqQQSoKtXN7nCEZTfx3t6+ZOOWC/8O7A
 7jUk1wKJJ/9S9Y8vHHy6YVsJbxVxzYoD2+LJ95pfAQiUyc1w5TVunUy5QEqQk/2FPuAWaV7iBKk
 JxHYtKkfvjbf/TY/qga2EmE/U2Hx2hrx7CUSNxuXHp6Zooyj1OGM1TM03mt2nYS5qVLY/xYUcRT
 X2YOiIgF16q7QXW9F8f9qrvjYiXQjONCesM6+V7oh7N2Dcm2uz8zqLWXGo6MgRNuuzD2ATKMNpl
 rrqS+uuf3x6SF6l9ikhFBPlh+VfBGfIM2xc1AfKoNLlEGEzqCCpBQiE13qVpNk2Rqi352R81KXj
 VvdjVccZ1XFVVfIxseJGCnk+ssDOWsLOzrW9PT4gDQIaVI1t5wkXZ+ue2RMAhTeK4YBYLqWt0hZ
 VnoWepFYPbdiJ5QA0YA==
X-Proofpoint-GUID: sSu1TlP2tC8NX5-K_DT_-dSUO9-6zxNR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170040

On 12/7/26 2:33 PM, Jeff Roach wrote:
> Add a device tree for the HP OmniBook X 16-cp1 laptop, based on the
> Qualcomm Mahua (Snapdragon X2 Elite, 12 cores) SoC.
> 
> Supported and tested:
> - Keyboard, touchpad and touchscreen over I2C HID
> - Lid switch
> - NVMe SSD (PCIe 5)
> - Qualcomm QCC2072 Wi-Fi (PCIe 4, M.2 key E slot)
> - Two USB-C ports with orientation switching, USB PD and battery
>   reporting through pmic-glink
> - USB-A port (usb_2)
> - Webcam on the internal USB 2.0 host
> - eDP OLED panel with DP AUX backlight
> - DisplayPort alt mode on both USB-C ports
> - ADSP and CDSP remoteprocs
> - Two speakers (WSA8845) and two digital microphones
> 
> This device tree was written with the help of an AI coding assistant
> (Claude), starting from glymur-hp-elitebook-x-g2q.dts and the laptop's
> ACPI tables. I reviewed it and tested every feature listed above on the
> laptop.

FWIW this paragraph would usually go below the --- line to leave it
out of the git log

Konrad
