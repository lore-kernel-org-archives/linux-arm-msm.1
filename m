Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647808;
	b=ojt1HQI/InbIWemYY6HTxR3k9pN2uZ5KKnHF44eQJG+c76wxB3MhNpkeS6CygoKWZo+g
	 91tbscI7gaaL7+cKJDR3NVE8GSujQqABDhVasfah6oK61w7hb9EwP4MB8qHv+0ZR4oG3V
	 f0LjFjFSAxV8vCdOme5p/WxL04nbBAegf4N0Ebg3ZxOO/7jGnckKId/QbtKF+aPG/yYbZ
	 RG7YAYJOiYZ4saw4B5VBbDcIfNSmT9/SY6f37Jf5GO7wRWEUJP3F5Ur0eXUBP8dg/UqhP
	 Vu8JCqlrw5/RRayPGTVn0FjLKsvZGqsjEXJ+XrhjDHAt3TQRSbvmap/MGPDx/QDEFQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
	b=wAVfqJaLEKTw5SREc2F7TBDZ5NYFtvA8T21TW0srybYYOYieTD+3WMUJAtFzNe7EOIM+
	 ksyGgmJYOrn66gRcrFgXCA+FxMyH4soOVvvW5Axx6hfL17VpE29QjhlsWO8qhiyKNqUHN
	 U6sR6QXmJR1aNVxzK0GictcAIGAXAXk9bP+OirhCy5WGAzRzUML/YvR9iedCqTx3/i6Pb
	 JIsEux9FDnyM1JVVSVfCTUMm2sgtZ0KdGyJ4xM4LJC0XPooOVevpLzEJpo0EuJFRLGFpa
	 jX5jAKzUkTXAkXQqFuSpUgV3brG5Rl00U/6MZxLaD5q3u/FSLGPK+AfeXmBMkVl0GoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9ekvbnx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1PaciZs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C044606A33F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C044606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9ekvbnx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1PaciZs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ9rM4162287
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:50:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=; b=C9ekvbnx9WW9aXdS
	zrh9/ylDlUzuOW23+Su0TR+OaQoCW7Op/2bAG2F5t/VEBD0iqkDlhvXnfoYYenNr
	RfDx2M/R92hBI+18Rvr5VAWzgS0asxrN5M67CsRqU4WMDpHM08m7At99wCsjGcTn
	21Nu/7w1mkGSPtb1FRgn26cytojVatAHlYgR2DMMiU2cM6RWrDLJv06DVf8j0PaZ
	zCO8lFtdNmV/kjfcWqn/lZZ9AttGLTOuBSX0EaEtDAMNaOxOhV6KYHJrE1TDyvS9
	XfSktH+itYAq0kBagwEmQuO0rd5mPw0aAtBNArFsBc8YDEVqEgRp2zlF9NafpKtH
	mzL6kA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0pkf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:50:06 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso5665421cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647806; x=1797252606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
        b=j1PaciZs7DwB24mceOu3ZXRAmxWaFS8EuHgGoqrEYJu2WBAsu/mA/gsoO7Q4cd16zJ
         UjfMTp9Oe/gAWkUlY95y/S4U9R+FDycBNTy/1HemGC2TEtAvv1QP+1RLrLkRM20dg3UV
         CA5ljiSN0P27TWjiPsaLTnQSudvTLh2g5TrTLoO3yzFnKRSSPj5U5pJXzSM9we4B1Ky2
         uSweYvmHP97M1PvA+0vcQg510EBnysXBlnJtPoPTvtG5KjPc97vc5SyNKfXwif09XkRd
         7O19mLEBcWb7AU9GIvlvB4Pt8i4hQGSN+hc0UjVmDBh49HzBEJidMUyQcXerohblK+uw
         B6sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647806; x=1797252606;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
        b=EhZZo7oIgVke0tIbyvXSJ8Ho7GXcjaWKVXB1HKYPjwaa7t9pmwcox5QE9cpTH4S5sr
         57DiTJ1BjtdgQMV02npLjsEvBNTlLLZfgG03ffBLsWrTkK3g25TyX+IIoZ8djoRGLrht
         KWdJHn9IJf0/i+XnBAPpJZ5xXJxDiy6+jcbytIQxLDAvZd86+9l8KNz2Hi0eijN6Deu1
         QkjNA3Dyo+W7BEW/uF501adtF2sd8j5UxKzijTLGJ0L55911ogndmGX9KvqaYzkgCQ2D
         ecDe8sVfswSjXcSJ0hzgvCFRrWbPpFOQ8FcJHu1mhkg97c7/W7Dltilgf2qhljuFaJPh
         DGgQ==
X-Forwarded-Encrypted: i=1; AL+hErE0ChttON+X0sCeso0IxDsWtGzWl6Vj16vLHEiL2CTl6O970O6F3FA7TOmn6rXfL5cfZ6uvcm0xUkdkBNCJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+qTRXQWM2ZDiAT7uKvQQctgoXu5CoKQP0I78ZC1E8NEiZnf5JQ
	DJzki/toTnlL+VtV08Tp7IAwwzC4YDS5xz321PY+kFwKuugzEXBlW3JwmrRLOyo1DRsTDNZSJVj
	fG0H05H5kqCpdHvg8MTIIQ7Rqvx2vTM13r914XhRVlV+B5rGarlsYC5x4KVVX/2bM09Ck
X-Gm-Gg: AZFdTZd5Xukjqi0X0DSUbUW/2JuzvhbxEkyFzWKWeDmGgLJ9V9GCzEBqx9VEvpe7pvO
	ydB+aNL3AD0v5I2qTGH3WqlUzn8gDdGrUqFjqf+KdJchyk2pe0ysdSU+WmWi0RuUN0b4VA2CUMt
	lbRcvcEfai+yE2sOT1s84p3umKJRhpQtHIV+yL6ke+pLk54jZz4qQRmyzT0ZsARewRo+DJP3nN2
	t6i7nAcRpR35pJypGnYL4VBshyTovtrzOk/bGMwaVJ4W6aq+Wg2Z3bFpyAZ6rp6d64BvfS8AxsR
	AmgwyAlwbGaJ+R/XZFcyg89492ggde4gMjWJbfwU0EuJ7G0FVqcqyqC0iYUeDGxn4qmw6oV2RmY
	XA7PgHPG6XmW3AQf/z4/VNkyJYiUtywOiYgxwjCvWdOCwo6Xmrkm3gs5f18+G6w0cJf/6Qw==
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr123148801cf.0.1796647805525;
        Mon, 07 Dec 2026 04:50:05 -0800 (PST)
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr123148221cf.0.1796647804819;
        Mon, 07 Dec 2026 04:50:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.50.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:50:04 -0800 (PST)
Message-ID: <c72ff4f0-89bc-49fe-901c-ce9748120234@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:50:00 +0100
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
Subject: Re: [PATCH v28 08/10] arm64: dts: qcom: Add psci reboot-modes for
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-8-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-8-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX+NfrHRvmPMLR
 XnM7oN7aojbwcAq/+WNynlyFjo2kUbjQQgMxNVaKcynHgJbH81/KSno57x8vhoR4b/zFNSrzoVK
 q1FVDWjsrVDmeJZifKBvT9xGFIqNeG0=
X-Proofpoint-GUID: _wFinJe8i09T_Lm4f1S_SMo6msRfulQ_
X-Proofpoint-ORIG-GUID: _wFinJe8i09T_Lm4f1S_SMo6msRfulQ_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX/xSIzvLmS5XU
 D8IW79YB0fIlrQlGmmHx0q3hg6aWMdvsvGVuLvqUltuwRO/j+raayaYtbrARsWCloPrTPzUWxbv
 PdFw5a6r3bt8JRq8RaGxiru3Wpk/OLOeLXSo+5ctUa/n0LXepTt6KifMsFmxPWwRbtpMuiKzX+h
 ogwSF7utm7w5IUWeusK2R7HfBL+lARwm1Zx4/J+llxi5YqvYjfTte/FNoWs6PHql2YGM6oYH5VC
 KRPfaMHLDCmJ2VJ1g8bdLBxH3KiJ+002tBeVazAKSsfHDr93w+Tz2jR8yMCObD6qw8z6QOX2RfW
 T41EHVbwDhjqIdhLz+yMo1jyKwmWPREa8mVq36PoaGbK+OaJ8ZoGM04+iubyVE+YlsvOZVKsHJ0
 CL+JTH5OhY9dU/4xgNhlQ48WwkoUpz70YddH1KO1cSTuFmVqo2Hl1Ab5BRCHIhbq/qfhHKZa/AE
 z5iAPmqZFWeCbc0cOyg==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16ab7e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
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
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
