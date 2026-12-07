Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639725;
	b=SbtIvZ7uTWH/yi4RdYQztCV4kX420FSgZjt3bIANorua583xauPJn4tN9xWxmme62RbC
	 V7Fdv8qUoJa0sNADlMUAar9nE9z7RahZZzO5vP1imOqnMgWQl/HynazWowaM8P/9vAvFL
	 H4xafVhAthZneveoOkHw3MMPuIm7LJaw6Th4sgSKEgh315B731p//BV2dx302wbRxG5d5
	 r/Xa+JaNRrgEjWnHvpyrOM6evRbd2WxYrbZS+Ukgy68ZIKmCg4gwVSNEMVyF/Gi8/rvZz
	 ybb6F1aX0SRAeXI26msk3BMasdeAhlMiSFrwXmljhLHC1Z7tLEvYggVhBUHw4lDkL6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
	b=j13BoyePB5q0fVDahy7s+oP/5zkjvlDI4wL8VV1hB42LuO6wBh4/wvR5gU1VkU+Wp5B0
	 wTgOIQZY7jz0EQx7OeFn4nUAZQhUoUoom2khjc7kUZjVyo/WazSMs0dFiDAuF0iawbqjo
	 hjtmZwCy1gnEWAHxdZfWe/hqz3Hi8MPXxQ3MK5bAxkM3h8Fbmv/l7IsrT87IIObxGDiPo
	 RdlR6XdBvb30MUIkekSeP5KJKgoSqKmxnaE4TlgprNgTbChi64HidIdmJ+0XneCn85AXn
	 GOuTxyNGOvmPugW6feinZFCEPIN39Daa5MvfL3QCr2F4zgjE3XQc1G5TG30okcm08Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lqsNJNvr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pqr/yinI";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF0C606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lqsNJNvr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pqr/yinI
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBOL1408792
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:35:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=; b=lqsNJNvrz5uT7obf
	p/D98lbnvI8rteEOBb9ZrvFFWuiYFNFYG/WjA+l9HS6hDKWn8r/lsiIjGgInssFB
	84fsi+FoZd0CcZW1dLHGlRv9EYlimEMaY0oUvE5dLM8GYl2nkrtwpcYmaI0MA9kz
	0q3KCX9wElySh8dYg82JtpBrklbhA2wLXxBEKYCZwxOHbLidOu66JxmYOxLtvlX6
	f2Xx16e0zPFurI8uqwPMhKAH3erAP/YMByBnKjIWgCmChVza3tyIPvGYnUDGglma
	U4ekPovlGPki4ETmeGL2a2NguYKSrhhvflapWV8UEp5e5hxlorCXC2RYQvc8fxSC
	1rhZLQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvy1sc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:35:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so7351081cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639724; x=1797244524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
        b=Pqr/yinIxDbHtcZEWf/+1H8cUGb8OCx11SZebEYr4xaxJIVPSoEbDuZNKS2Zza7dqf
         x3OQvGaqS9SE00vK9ZQ66AS1AxMcsT0IEG3gAN+YZZgjGtUNnEnezuerODR4uEDF3/am
         8kiucVRJtjf32aEFLqlDP866ehqOtpkJ7ISpmpKBt4uzrnvu/bHvgq85gtehNRrZLAah
         SPkiBFBkONw2QxMyQmPc/pCOShWLC96RU0Ff4sMV5FbqUC5hZvyWG02mrn57XhCgpRJf
         JSoAi5rj9Yi1lRVTworlNJere9roCvGhgHPc+5xjI2omnG5si+Jy9FGUta7kRpyZKU8I
         Wg8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639724; x=1797244524;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
        b=sq2ICsa6+9Knx12uLza4YrWIbwr8yx/lvbIuqnE/bl0WW3zEoDfx1rcAv1ioX3ci3I
         s33nRdA/Mq985aFvO20emDhWFxGsL09pTRml97HEKU7U02uPlTDDmtEV/LTAU1I5O2rR
         Hj5yJ11nD0ONOHOxbOLJm5k0TqjJL7+iM8EhbesZDNHNINaNiWPaMx5wk8XvTRLBDJb1
         F3XrpLiaGoveoniq8lQAKW/jwxjzu3Vistmpl3D0deT/mdzpoFugqp9s5vRiGlDp9sAU
         MKnW8WOoNZId+vGKoFJb7u4vKpjvAVLoUjFEri3cRQIuz0r14hSjsYb+J2K60cb/9hcE
         /AEg==
X-Gm-Message-State: APuU4Z9xMWz3sZLR7tK15IDwTR6pmwl/ugULx/y3SjqMhiFL0QDG1IvM
	tPM07/fgUq4jELYEG6BYy427dr0KTnLc/6QInFTafYo/HE6e7gFaINOEGJIsA9xAiupt/PRZo5G
	RtprTW+Hg1GBab465nL8/QGWFcuxN9oApXIhVVurOnJiYWxSyy5CiIiNp+iKTjdLuIXS3
X-Gm-Gg: AZFdTZfTmoCqxMvBSsBJcMINf0j+6rSP6/yAYxINjxcq4zx3EZryM7FbRT0jyseVvzC
	rUGIGcmulvut4FOgpTbAnbH4tZ4k5vz5KU0cXb9buWihrKD1zUDSnIc4KWQ6hB0hav2Yvu22E91
	+MrPBczU9Dg4zq5sb6jNKxx9hvAeAiHlihU9jeff+rp2z+9DefDwQOsFhXEEG7UY4mEqLzOoaiI
	UwHrR9rpaDsOvegupgQVFDe4sY1uAhNze9VQnZthwQMAprWxXVZ0qCc+gASyy9A+sppLqVrmPRt
	PQ/DkcRaFFj6jFVcGW2Btb1Yr53vlo0votqaSYxiurVMcPul1NI3OBrOxiPwtvLj4M5lq4mn9I3
	gCbWczSulW1Ut7DNrGWZMh9iAi/VXdpEo3MUZBfeu6sYj4JjDpsptgY0toMFqbS8DnTRbnA==
X-Received: by 2002:a05:620a:1586:b0:944:12fe:c8f1 with SMTP id af79cd13be357-94a8e148516mr1112603685a.0.1796639723464;
        Mon, 07 Dec 2026 02:35:23 -0800 (PST)
X-Received: by 2002:a05:620a:1586:b0:944:12fe:c8f1 with SMTP id af79cd13be357-94a8e148516mr1112602385a.0.1796639723008;
        Mon, 07 Dec 2026 02:35:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe56d8sm2854391a12.21.2026.12.07.02.35.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:35:21 -0800 (PST)
Message-ID: <d61b071e-b310-4692-a09b-3915946d0f75@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:35:19 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: qcs8550-retroidpocket-rp6: Remove
 pwm backlight
To: webgeek1234@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261122-rp-qcs8550-display-v1-0-d513d9819a34@gmail.com>
 <20261122-rp-qcs8550-display-v1-3-d513d9819a34@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261122-rp-qcs8550-display-v1-3-d513d9819a34@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Ku8ou3rMYFrfsUf76DNLt7iLlpcQWj39
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXyVTLpmEpm0ug
 Y6MCjYNQhcXJ1VF6H9+/PIa/1unvjhqRL9z8WoYX3s8kC7MEHfOdVWSxBJcRGEFGMYpZ0RZfTkl
 aRIXtCBsxyb5Nq2MWr74ExqC18mdJylxc9Lxf6bDGITcV+VDSFnyJdglMjs9B3jI7K73iVS350J
 c+LkCSepeyHPkX2EQCr+4Snf/gGDHxmf95TZgMXinI5ka2Ruf7dv6FNdbxXwCFiQhoBVYsbNBcp
 8kF2YB/ioGe4sTp7uFqglgTCBIEBH0IN+/Jlzb5GAdc5vL3oowUPMTk/4q2ja1chCEsnfPnPFZi
 jPCkfNWJ5qNizdN0mYUTwE+TeS/6/GeNSMWgkbb0SFCYA2Poa5xemlj6WvdGVr2v3165bP4Zi9T
 C76JB+xfZHkVP/Zwh6tclkPzrL3WprIAjTwhM/0dTdmlQZPaPMkWc/n1d4ljBLlpZrzsITTW8XN
 ZZx4w9/s4KZ/9ppvteg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b168bec cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=B_kPHPQ-aKPfKzfxQ6oA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Ku8ou3rMYFrfsUf76DNLt7iLlpcQWj39
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX3e5W576p8O+7
 4M/xrHibi+PdcXMebdgmeGg/kWHkLQ3FWm7UhrOlC9Aop/2NcnM96Pm9IWRr0kckot7Zm8jz123
 XAzP6lxBkfea8Vta7CXuIe7q0R/Wu9g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070031

On 11/22/26 10:46 PM, Aaron Kling via B4 Relay wrote:
> From: Aaron Kling <webgeek1234@gmail.com>
> 
> This device does not use a pwm backlight, it has a backlight controlled
> by dcs commands via the panel.
> 
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
