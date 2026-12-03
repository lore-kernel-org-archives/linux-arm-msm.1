Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304576;
	b=zZVBw9xCWiAlKOCW5OGz8HX2aiozmbBDG6CY3TO4W0CisVO3fcnOVA8OkDl7mpCaz1rB
	 LhMmoBi1NrmBmqe5rBsjkB053vxBn2r/L3KsBkaNXHg6luPD/U3vH6iJXLaX5duUbqxbK
	 zHBQYyxyEszaL6rWnKh7gCqQOUUioEBIRGVwsz20A20+wkTS9y4UmKEexhlavV8S+APiE
	 zobBBrmRphXvw3ItPxSw1/2HSWsaJewmrFdTMSY5sjBzPEvz5NVa+B0+0ijGICVa728S0
	 OKGEUdtG7d8LYllRC3Ys6VtdWY7tPZzDkhxvKuUNqLlDjLwMr54A/BxC6XgJw6Q3gBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
	b=pebQnx6tD3WjTfX55oNybhlMH1vYS2tCo7kbC2epHWvhlPD02G2uiB0eHuSS6R/oKA5A
	 6IuvTqH492fvsn01Hdsws8TIsVHpisE0ZODyGBl4oQ52KD3PizbKQsXJjTUAXf9EMW1RP
	 8D31sGv7aXdsMCexcs2azDvoRjcL+ktMQttP/tanRFRhOeY/3DUa7y+dTvWeUDgt7o2G9
	 fh7NfxOZcrcNKlbbrkhT0YjUohftg4jIPNRYJtMGRLJjXN/OBhwnT2xQ/etaf+FcW9CU7
	 x/beZQhZ0H54NEFVheW+rVmfKEuWhB76r7Vfjd2b2pYz3iXNSM3xfdsRESZ4IkQjapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7C2p5KJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFKERHCO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF58606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF58606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7C2p5KJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFKERHCO
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGA4A186313
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=; b=N7C2p5KJ+1Q6FpSw
	WH07QzcqTwh2CQ4xqvzeOQysJ2C+ri7TqUzI8dj4ac/2I8mWki61VepT5U/ZC/7U
	fqtcFZDUxrgtiBS1LRt0F0twlqz2o5QA1TmAoQZsyO9dUUJ4MNdGgYkkBZXTRU48
	mjP8XQuhT88cc0+eE01qeWpUOXUpJ4TZ3t+BmQPLMr0OTCHUubS3EbshV0uumhwa
	+GwzALr/dYakO8yL2Sb2K1NgtBLTFOcCPQNeRqgsnqFVfTVszF6ZcbvZ8+jzXnWF
	bkWXA37B06O4cDbN0yxXZVvNLeeQc8MuVc4Mt5Dm6/IjhxnUMpb6n4b5GPc2T63z
	37MKqg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hqjm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:29:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94964828890so175407885a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304574; x=1796909374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
        b=GFKERHCO8an12gRuaD94k6kvNGyDe/27ezjM3iYGIMmf0c1GglgbotWcl6NX+B5/dx
         o9/l0yGHktcTt4rzLA95kySzavl9cgjcdxwt418PC9hBBAL5x5IbquXbIb4IsjyB0A5I
         QZHQjzrmL2aPBP0nbYyknmna1igiEVzeGX/IaltmJgMHMe7PG3eVUnuJGX0lZ01+8TyS
         mAwJqN9HTo68eeBPAQ0Q06lY30zDCdMgVYNrRJKlqeuTzhkhEB9+EdkjOLS4eDDJ720Q
         rvd/67sbYvYz/kDcZlIJzohhNniSAnbarwD3LB+lIqRxvTcg6xCS1uk0JySopz74gxns
         tQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304574; x=1796909374;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
        b=V932lf4PESf7iTANfgR86Ls1ni3hbLoz1wDg4dFR3hj9KB/505Zou5PDxtuP0QUKJ2
         XroB40eboFRBbsLlOvMoAobSFi+b+RllCtSk/eeBJQB2GTguUM6U/x02ZUkIZCf6P18D
         VTUDfpzsXQe4qCB5Np57HtYEblu4wGsdbI/0Ads2H6PpX2rj7WL9KnEU57uUSYDQJWGX
         aTxlzWPfJwr7Cs+45XooVYkxCctEeUtAagJQkuu81DP/Kydw7PnPZ2UtmbrOkltY7bvB
         IDmmgQikDhV8W0pDmOV/icPXm/MESgO5njaXJu1815XpjQ5jvsFcPavFzf1p3AX3Vklc
         nCLA==
X-Forwarded-Encrypted: i=1; AL+hErG6NmsHloiT0D+7xEo8TWUf/lPLo/GoU8D7KhL/IeBp5EGUrxYqgK236fsSRWajfe+90tukkzH7faM3BM4w@vger.kernel.org
X-Gm-Message-State: APuU4Z86mRGIMCtKw9qpDEpnyc6CQ4VpCYYSK8Y+Igj5oBUAAGlz6SGb
	eudgwA3dN3m/Fzff7NdJknTI/OhXuUiazqOz+wTp1JF+SQuf19p0hgdnaOJRA4gQ6xr4fLasU9x
	tGIlOAs8RffVwuj/70OGnVHsrzCRw2UwJkUjcGx6xJmm6XseYmlGBRavwMppTLmet/eRC
X-Gm-Gg: AZFdTZfNlo/NGOdUX1Uon6tC2nclFYJYLGHEBnpXRn4gwsBY9ydrVV5BJ5haOppHxLG
	RQOmOc8va0eDgQiHinEK1okCoOvBxGVMeTsjZFzCOa6vUmPmaUbriB82HlVcmGotdbvqr9ZoW5l
	n1i0frzMb798sMlLx1LY//NxIqzIvZzkq/oc+agPPfsBDrFTxcPZcIZPLQHCRoSJGEgnH6azcZx
	8NddiM0iukTcn2sMXa+rPX6uCzB1RCqi55e3Cmomec+th2WxNZz/bJqLvsT7Y0ofru9ITWRjb7/
	mPxVI579EWPYt9eLj2/Ysv/b4iQ+kO3WX2ZGWPRXjqCT4HXQLdEWagRwtD3MP5SWc4HKySuDKq1
	aDC3yfiszF/wwBKNGDA9Tv7C+cnot9iIlYqbU6Rk+Y9CHJmnuhWTwWA1T0hbwFdMyIvvzdA==
X-Received: by 2002:a05:620a:1230:b0:939:8148:1e3d with SMTP id af79cd13be357-94a745a86b8mr286768285a.2.1796304573742;
        Thu, 03 Dec 2026 05:29:33 -0800 (PST)
X-Received: by 2002:a05:620a:1230:b0:939:8148:1e3d with SMTP id af79cd13be357-94a745a86b8mr286763385a.2.1796304573154;
        Thu, 03 Dec 2026 05:29:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:32 -0800 (PST)
Message-ID: <2d098e6f-fff8-446d-ad97-586cccddf70d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:28 +0100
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
Subject: Re: [PATCH v27 08/10] arm64: dts: qcom: Add psci reboot-modes for
 lemans boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-8-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-8-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b116ebf cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX+xQwtU8MkQBb
 ae2CrLHkCXkeP2hYanULM+4+lZQ3LjIrniX/kqcIGR3Xg9RRCaNJR8pYZ1IR5l29gstkSwPbcYr
 JqYh8RPHKfwTbO31evkQwkyoYUX/kADYN6bHJSw69alNGeqXafrY/v3+ipXK4davZbxLSpSvClb
 DJqvb0LGMasgdlvsUkXGmjZGx6q2z9Cwm3mFZdUk3z5X+am1wQLpJW8K5F4aOf31FuuGD91lPAV
 OU03/EmcT7spxEKQ1PkAX7Np0r0Shu1V8mwEn1nxY062B4b081lafulrR3nO32LlzW/i6muvIeA
 iUConxNN1Up6mEGPQTwMGzDjv0GE43joynkXdYfydCJaTm7upFbpTjypjybqMC27m2ZzCvwbsk+
 tOmHH7OvN3CKNTKFy9cXo23xqFU2QOKSZVmllGjvzo30bbc7uLECE7GfBYD99c/hw2fXVeQi2ba
 8dC7ICQqUwU7VNFCbRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXzcdUyUzsBAfJ
 teNo9T7Bj/rsTHSWB5hVScGGyRmlEsyawCR+EKRo2zgOQIzoDiXTvn05FAI0EF/P0asCbzRbp6B
 nEKtcRhBQNLPLLrY00XtG/P/kVrkVN8=
X-Proofpoint-ORIG-GUID: kyFCbBT_e7asb3TcQr2JxajSDJ8xTjzE
X-Proofpoint-GUID: kyFCbBT_e7asb3TcQr2JxajSDJ8xTjzE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for lemans-evk and
> lemans-ride-common(sa8775p-ride, sa8775p-ride-r3, qcs9100-ride,
> qcs9100-ride-r3) for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
