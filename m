Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300260;
	b=SzR1ohyKMVw1nlzfkHn1inUxRRNsVFATMCZkKfSq5De5/3/ox2NUapJTqNmFpxiRbICf
	 FfIqnLA2TXQQ1ywzxk9Z4QpK5pfxyhBWZFOpaA/mGVuAO2aIn1OQjT912l5kuRZp5hrk4
	 J4Uan/iwIO8g2r9PruX1Ey5udfru4pt6P1RppllqtxA/M1m9yzRPkgpP0+k6zOJemJIPs
	 mY1i6PoEEmSjugZTHQyC/u01TrmpdJYWz7Ime01xaWiFOHNoNmWrGcmlEjQNbbYp66pr+
	 gHuzkBkLP9AKlpTIySSTmDDdIaPVl5exUnxsg7NoK9yDlu/crunrGbeuX/eWguG3/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=;
	b=b7sLL40adFrlYt++mGVsRdnyIyJO4JAVdZSLS4U8smXbYHc/xhFqdoVQHvXqLBOSK6Nb
	 +HKX9quFj2r3byu7pdWcWmi1Ak+RuxeK1WfCkTMRBCtqaz69aSGuQVdn+mSSU9VNpkOk0
	 0jY2EbDT4Q7SOHIZ9qnS7oqhn7tpwKqZ2nGk6k2vWA8/QLGh8V38E5b2CTTxzOvMND71l
	 tQxmsTvVXHKtY8XvWVXFk08bxzNvfR3l5rZfxe/v3hR1AliuuSsKxWnrU1V8zlVZ4M8Hq
	 17OuHuxVSseZBzpuuI7H6kXVozLdlhBObXTaW/719c745muMPHUaM3Noh1A52qCvtxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aX2kHIUK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cor+dHxS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB98606A33F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB98606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aX2kHIUK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cor+dHxS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGSv31874401
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=; b=aX2kHIUKChb27RYl
	LkEu7aGF7uYd7MjpwRJPheO0WlKjRNGMNiNLjCM8vkK6eIBpYt3XzExhrWBw5JR9
	+yhTc8Y8ATPEXhDdVT29pZBWT1e4XqctYBmKr6fzKOpC5aib0tKVrPsKCMXKGGGM
	XA9xpCai+LZ6nw3Kffaw7ZrE97lhVGetNZWcdWFOT0be4X0xGKFMXB0CQUYDOPMr
	P0/flvExvO6FU8sFyPoEAyVp3jz2gt3Bnral3Cw8eBzIdrsF7mw6hT5idIWtbaJa
	iLtbMrjYRQ1ltBJSENSdy8dUsPaW53XDAChX+4evbpMOfkqrnQyyoo6gffedIMtD
	vLYxCw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29d29-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:17:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-943fffbc5dbso132958085a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300259; x=1796905059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=;
        b=Cor+dHxSzTMXUzJrCjUv5XgjdZCu5nBeIfuYUgweYQ4FkF4/D6+s0GCqxUq3SWKvqg
         Zkdv2+7T9osuSIgqpNIptRKMO6QFsFwXsspZ3GoTIL4anOZxfWwztAGzXY3wuBJ5ONzd
         udpLeQBBU13FSSQAO15c9npIIntB5HrW7hvViNrxIVvf/LYMjUiSLEP/i0mA6QYpqtLI
         3beYsIQeenljPMBvDJghSttdwJoVlY62Z4rSF+wlHqHP1YO+GkQFtc6q3oDy40bcLfsB
         HyX6g0nK0Wqg/aSnDkCoGpqZnidEABgOzZL8utn9shKY2LYySlgEyIUcQSMXnH3QIh79
         M5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300259; x=1796905059;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=;
        b=nFziIig8IUqYPArC3V/aT+IWhLxvWv+x77UKACTJSVnO4f2fZn9TD8UtLAC+9WF/+a
         O00EJOxMk51QYANF8K2LLHdUy3NMvxminEVgNQBUpwUg0e11YXxJqtYHo5m2S4zDLfG5
         S81zR6u33V30qqlqYTsL8hah5v2sdFp3xLrLMJBIY12MwnXim63fPRON9fvtVsXxuSNk
         zCJ6wuJTKDxETIvveBDhpMwEELY9YGeAi3IyR0iBD+kUjhkDwpuCne/IEenoa6/fLUXc
         rHs/6aiK905gH31bScRGtFBhiqfwmb4E4oi+8Gspum9LjhP//aCAXJPE+zzZAtptMRav
         B4tQ==
X-Gm-Message-State: APuU4Z/bD+31onLHrJjey9vwN3N6vV3LKobRe1BvQlrq7e6jCrYJCbCU
	O1pFQZBjZYBQSxBLQb5Snw4RzUMiMTJjJ9lS74dISyEPy09xiv7MDSGxmQn/U3gkCjbF87UDmv6
	UZR9f+NWCkZo1fU6DwF7aHp3VaYSYeZnfvu7gRl+N6bF9gVNG/L2vJ0k2fA++WgF1h2QIvljW74
	13
X-Gm-Gg: AZFdTZdO/FYwinEOt02LmExwXcIryJ4KpjlNxzYw8cKCpSZYFjBHhRMVTkeLF9y65by
	dR70NRHM+x/n2iKMp/IlJgSk4o7SVv37ZUxA5xU9Bcy6K9HYWFHmyEQUf5UI9EzKLqKOjfrSfLu
	8yU09Ot7J5MbkesxvQ1CyIo/V4B8G/9Ktp0qik/u1Y9WvVM9y1+lWuCby/SbdkFUo9fmI6cV0c+
	vnKJezYek9GfkObtK6WjlN/YoctWurffCfZ36Gi3+lblZZkzmmyQzZr58y4FyPtrjCyvBDvynFX
	hMzBLXZB7VRe2Y2E5Ey/agmH66tc/DRzDss6KtGnhQvUO5X29DEyxUmHD0KIqM1GTZpU+dep0IL
	hOK+3lyHufqemoW76nukL/kQ560JTrV9YPOERlqMklTjZYlqARw9RwI1r+Y2wTlorNpVNLA==
X-Received: by 2002:a05:620a:8f0c:b0:949:7642:6de7 with SMTP id af79cd13be357-94a745a86c5mr211295185a.2.1796300258411;
        Thu, 03 Dec 2026 04:17:38 -0800 (PST)
X-Received: by 2002:a05:620a:8f0c:b0:949:7642:6de7 with SMTP id af79cd13be357-94a745a86c5mr211291285a.2.1796300257889;
        Thu, 03 Dec 2026 04:17:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1430802266b.37.2026.12.03.04.17.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:17:37 -0800 (PST)
Message-ID: <bd15ee2a-8a50-4a2b-83c1-8fbfc45d4145@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:17:35 +0100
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
Subject: Re: [PATCH v2 2/3] arm64: dts: qcom: sc8180x: add IMEM node
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126-sc8180x-dts-ipa-v2-0-e919ed1643c1@gmail.com>
 <20261126-sc8180x-dts-ipa-v2-2-e919ed1643c1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-sc8180x-dts-ipa-v2-2-e919ed1643c1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX0P00rCwuWAvX
 sm9oU5RyTKPS/pyCuDsixGqTMM/KKA2ljNn63MNsfywI4WUZHWlqTgVCq/He5n9FCtY6Pf/H+5Z
 PRa6/5TDJMO35L59aT8VTnSlfAr6Km42iKdxp0QknhFFw4XoCRH0s6CweH4GK4ogrZGoYPRtEfV
 U9EposLq0uzIrF2Iqy2835v4UDfQUK2PlB4sKFiD56GCHEHzLgnpf7D4bZBJqQpFDb0UdoR6Mpd
 /zEIEp1OX4g2IjU+KJdisZqRLRvlDgFIKsHNt/ceWrsFIHkO1MFeKr32RlQqIlQsq36oFRBJNnY
 1mqVQM5UAxMi3UtusTrfmKyHs54dDu5Dc+isQwWjml63dqptVhifosXsakeV3wUmLiBhRi19gjg
 GfF43S4US35PGdgV0NcLnnUKAI10POURXzvV5ptzApwH3Bzb9TkpVjqzSGqV1lOswA6PINNq6FK
 Mg2i1zR8FPQ1mvKf1Xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXzTCXZO/IVpFR
 GjROzHrK9i5CAx3ieFy3jVFlW1o/R6A2BiMfyPiIy75ZwqmHajhXf1mMH+6lfWKtdpfafc+uGUc
 YrWB2Qa9YqD1YhFw3sk93HHFF/CeJ8Y=
X-Proofpoint-ORIG-GUID: 1Uul07ZarytrDZzCiaBMd3IjJERsSy_B
X-Proofpoint-GUID: 1Uul07ZarytrDZzCiaBMd3IjJERsSy_B
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b115de3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=xEwACXjXRqJ6zTgxJ7MA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

On 11/26/26 3:10 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the SC8180X IMEM SRAM node (sram@14680000) and describe the 8 KiB
> IPA modem tables region (0x146bd000) as a child slice so IPA can map
> it via the devicetree sram phandle.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
