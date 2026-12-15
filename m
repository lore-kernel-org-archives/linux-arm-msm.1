Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361199;
	b=mTbmTrV1Pb5I1oALB1enh+zkfYvqwZPr338hERrkHSm+tsgnGa7zXT/nPbdSaFUqgnsJ
	 XQ95zg2/TIvctD/FUxemrbhi1a6szvzr6TYtNzbntHGu8cPS6iSJgqgoJXaZNHoPkFS48
	 WHGZPwgsngh4gddsEOJbnbGKd10m2TYIYO0pFP/xCQ26Qw0CyZwbttktbbacbD+GZlcKY
	 aNa7MDaT3ZbF3Uh/XAOCdPZZfR4ZgE6Er2J1K7VAxOn14mCU2fjiurdNRkTEPpfrVLj9Z
	 VpuTYWShp9/w5XCOwDZQ01QcJNCs14mqFl1NEgLsFfhxmnetaF4+IA3g8eNMUSpc3OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
	b=H7Sl14PCXWAZokw95/pBhfUjs28zmVVVFsh0UaydRSdn020shVEyocdAMqR87dTDA/nN
	 8STxi2Entcxym9yL3TntoVOLbSswKIl+cPueiJQtzsPbLek7qxtPNtiQ3En0mUwoFypTy
	 V5kJOod6u49gC7Vr0NoqJU0aqzsOyaYDkwAxmH8ZD7aHENJfkYOBkySbcTZIrqhF42eWu
	 BG0i29Rgh7G5XD0vgJ2hlLYj+FFf0IVJmlv7dOQVTAaB9udXsJne7M4x1R+MUveUB5fl/
	 JA5VxG2J337+WAz4AiVSjdtdMKVFJ+2ExUcRO+vZesGLe+yBcaNBS3PnmMgep2FPFLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cKg+GyQ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JPEyZ2DV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F252606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F252606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cKg+GyQ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JPEyZ2DV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwbuD1006552
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:59:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=; b=cKg+GyQ2A9N4UFiW
	4lPYOJIPMPPcGh9vm9/qPwdqLwa12u+Fg1zh72yo27SQmj40SpnaAOyHocb2xv/m
	Avq60siCpgrUhXB3vzNAwSJbxfjigSRkyGWIHSFXyheJfwC7KwyMZEXmTXJA707C
	6QAMAtr2fr2Cg2S4Ts6TvWuUHlPI56ccqsYvpTYdmSiLG4qynG+dUOp3R0g3EM9c
	ffXqBqhSr9O74i+vtU42IRwg2YramoqBBInEcY9ciybT0hmN063WcJNVgTPdWq7N
	7hxr81Hu3xjit5l6l3+q70uux6lk1ofxxYASYOoT/8rLLaTdzCaaIl3BdaUMfu+r
	RcY16g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgu0w2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:59:57 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602505b32aso11128531cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797361196; x=1797965996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
        b=JPEyZ2DV/hfIeVjZl64iZMiZZ0cFnuppQ75sH/ETYQBMabOcyBiW0duE0VqlSSbTFu
         ohAns0ehwqMm5aKg36DZ3LGsVzC+D3t1UzK9s2heUXrSoSVJGeI2N6E3Qmu38bwU+NLb
         fxluen8AZxGgWNlqi/+V8+vQSk5Q+kn3X0iBFXViWYS7DdFI/T8IsJmaFytJy0cAZgId
         GJOy5rd7dIJhJn6VGnGcVcdhtSBobOv47xAS5rKt/GT/G8403FBAOD4/xSXH0/aW9BDa
         BbUizwHqhZpaN+J5v6ctnFrTo3kGBpFsggkm5yFgj1MRNeCPLfZHUbQ60VoYOOmyKFhp
         HTFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361196; x=1797965996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
        b=Er3K1Lg9RK2344nEN5uVyziAGndq6tQteNUYSj+9WidGDYz3wrC7EEdQN/gh9rt7hO
         xfiwxsSJy58s/VC8FmGzcwe6sixx5iaTajRwaGxCaCIggotwMQVP880f05HYmfZ2q8zs
         apnGbU3Kj+PU9z+Yj6AVh85SzCwQg/4a6D6YFLJfcc4iVxaOexnkWyCkz5PB9FG+SCNN
         1+CGVDGRrArZ8zSpvRcBixhBvu0XR5G0UxIzi0EKoY9yHVhCA7N7bTSBPH16IWdmgzBd
         Z8NB2z0KlnkGB1pRpm+BTL/L4bEVIZinkkIXOhkM+6fWbWtyDknguVuZ8yAAV8rU36yl
         HjhQ==
X-Gm-Message-State: AB4q+uGyfRqia3J0LEZxXUAU06bHdmIBTNG7fk8n0bE0XTj0+P9yusQG
	f3xlN0NSIv1maLS+FdFnez4JjwSHjDqiT+degSnc4v5d3rbuaMAfskzHiaK75FfuRgyP2j5Z4et
	GTfUKclHyPqNhZYamH86fU+caccfNGxTb63tFhkx4Gf0rpJEmbQlj0lu0R5wLWRGI2pAx
X-Gm-Gg: AZFdTZd6rugd8SzFbOACkOJfBQpe+E6da/hygJLFeOawmOODTF/Ew0WoQa+vYWfWaGY
	xzVE08FBn13K5XhuAKnkox8VrW+JQhYr8Wy1v1sdPSDSEDgQoZXH0Z7ftW+1Jk6M5MyP3ZNitUA
	/7JZZQ5s/ojKj2rOv+5TXTlj7skZFboAgnZSZJv0mVs4hW37MZ+GdSDc9I1V56PpET/R5uPLEFI
	JE+R0nWqq8PKn/q5Q/2j6k6AjWLE5HH2FTP/k74Vhg7YT1EKsT6d9qZ+8/07R3ILd2UBazWeasM
	1mTcelrOT3Kur5aeDUPJtqUGVvwCsvjBNtd49wrRwEVPudMmJDTkET1J/LoNnaZWTxyUPH/dFhp
	w1YkqdzT5HAitLWUGaRDj5A0DUWC9sGfvIezVFww9wYtrqyG2Q7OE+2PkHVb/beljL5a5Ll9gAJ
	1l+W8OBnBTypfDKG9+MpXa9r2niqozeg==
X-Received: by 2002:a05:622a:d18:b0:55e:9e4f:d1c0 with SMTP id d75a77b69052e-5603dd193a4mr5018301cf.63.1797361196498;
        Tue, 15 Dec 2026 10:59:56 -0800 (PST)
X-Received: by 2002:a05:622a:d18:b0:55e:9e4f:d1c0 with SMTP id d75a77b69052e-5603dd193a4mr5017741cf.63.1797361195913;
        Tue, 15 Dec 2026 10:59:55 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:b6e7:fb2:3099:32c? ([2a05:6e02:1041:c10:b6e7:fb2:3099:32c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm85005425e9.15.2026.12.15.10.59.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:59:55 -0800 (PST)
Message-ID: <b99d1650-b6e1-4550-907c-0bdef341b606@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:59:54 +0100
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
Subject: Re: [PATCH v6 0/3] Add Qualcomm SPEL powercap driver
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: tgWkidRWpnOTh_oTHPwFs7wU_W-9WG2G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX7bssk2t8KApy
 hx70fa9W69d0Uh6tuhwslfB5pFPeshkpxIzq661gofqQqRNTCCMPlmpb2wSUK9H+ePzk+BG3/VG
 vKpmvW5LDkMKYgwdGVCCRVkvqeVGHR8=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b218e2d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lP0EbZA4Ddx5CK89afcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX8VdF2THCrryh
 BBXWxeQDwqErGGxBkmOgksDqAGb0lDF9zELNndtWVDNsAJfxYp5kEqH1AJfPm6SqVdX3AotmaG3
 xL6bxw+/yMkIJ23b6KeUKznEgYH4cM3sTJCtJ3p+CAu562GRSSzavWI6lCs4Gsv4nHsVsW9oJ+A
 ExkA3YDGli2ugMxczMlfXTFc3QZz94GuiS35ybV2H7hx9TsmH3uR/qvEM/L9dveZR0l3nwYWztd
 0S3EF/6uPNv28XP8wQLsynAPPTnj4ivH1i38sUG0Rav3HTiyI+Bz4kFAZtugi0uLsQsH0wunDTe
 DFxnqu+gGKqT8sORcKyR/kgjbqv1fOBMOhB4IGNQeD+w9S8/YkcNTRJS9U6VzZn0uzlKmG1extS
 jiDs3+UkUPmpF0J6NkD2B1zls3j21mQOVJXbMZznyMCNy7ez7nNvTSSOdTfUrrC/Fj9X6dnlIXo
 9/djjHd0UzzFCkvhWRQ==
X-Proofpoint-ORIG-GUID: tgWkidRWpnOTh_oTHPwFs7wU_W-9WG2G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150075


Hi Rafael,

On 12/15/26 16:13, Manaf Meethalavalappu Pallikunhi wrote:
> This patch series introduces support for Qualcomm's SPEL (SoC Power
> and Electrical Limits) hardware, which provides power monitoring and
> limiting capabilities for various power domains in Qualcomm SoCs.
> 
> The SPEL hardware enables:
> - Real-time energy consumption monitoring across multiple power domains
> - Hardware-enforced power limits with configurable time windows
> - Support for up to 4 power limits (PL1-PL4) per domain
> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through standard sysfs interfaces. This allows userspace
> applications and thermal management daemons to monitor energy consumption
> and configure power limits for optimal power/performance balance.
> 
> This series is based on top of the powercap hierarchy patchset [1], which
> is already part of linux-next.
> 
> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>

Would it be possible to take this series?

It has been tested on several platforms over the past few months.

I realize we are late in the development cycle, but this is a new driver 
targeting a limited subset of Qualcomm platforms (Glymur), for which 
upstream enablement is still ongoing. As such, its inclusion should not 
introduce any regressions on existing platforms.

Getting this series merged in the current cycle is important to us, as 
it is required for proper thermal management support on these platforms.

If you prefer, I can send you a pull request, but I would need to base 
it on your linux-pm/linux-next branch since the series depends on the 
powercap hierarchy creation API.
