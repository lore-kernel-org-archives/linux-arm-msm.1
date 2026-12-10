Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898729;
	b=LdQa+O7wR1eqnbGChTcOVE5Lz0UbASuCaZGgXmB2JKh8q8dVT6mqqsRbsNq7xuoY9tP7
	 Urdf2qHW0w76LknACaYOlEgSE1cV3Xd2O/YL5B7+RX7fBDQ3RD8J7mEdB2o0VXvGMG0hk
	 7BKfaKEJafwVBrIyWd3rZ6tbbhNcHLILj7JIVEfbDiubzTRa7oOBsRLA0R8oiNtEJ0hFf
	 CBAy2+z99p3DX6hREwAn2b5xWmWo6An+JizGJF/v2yctjBLC2Y8r2PbFvcI9g0eCLWQp4
	 0Sk5i7PW9CaaCdnG1bQA2uQR5S+Skk564se2Z4DcehwYt1CkOVCuWt5khOws544BUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898729;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=;
	b=QNkFh3o+MIE5fYkktbeDTdsXGka8zzD8IP4VyHSFxOS7tdWNaiCCW0jAq4pScE4HUsex
	 7GN6BJlKcTZlLVZZw0w5j7QkdCM3auypBRV65zdW/ZBP8GHM9aq9MBc8ql04sv7rNth6g
	 FTeOF/vkO5w2SHuY0xirNkH2FUkcfa2VfxNSGDh/uucOeawhYNMO4uXp9NDmlNSF6L/7+
	 71I5UnxlzCzz46dXmLofsrmwlJ8GDWC4TpqFKdBVVV60sjZJduax0Of0iQfrPVioVMZXi
	 vhYU0ekf8vFbY0fRyzoDcd/Ol+mKn6Xe3TpW9okJcrdnEnojI95CxBaFGmWJwG5Zb0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsVZ3E0D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Suwkm80S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4466B606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4466B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsVZ3E0D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Suwkm80S
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6920k4012932
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=; b=FsVZ3E0DLjilbb2M
	4dvTXADUVA/V5ZALucIoNSVb9R3SCutm7oqN20IfP1tnEJK3zQ2iIlyKV4fVG9sE
	xqWeFrCMkzgG2amEX0GKYuhB0JunhNUv/IdgcdAlWjH3LYiV/8XsWv3VCLivmbCu
	31sIRQmZRh7v8XwREOuf3rpXASaFU6+6nBxUxXHhVSovwITs0bkmbEuqLPcm09e4
	sNZNq9IgJVb07KUE/CFrHw3PSHSwvuYtXm2me1yGScoDIK0ixYrYIklRX+G83RZ/
	KIiByhGNe0QaayLkr7xueFQxlNyrEEx0P+YIcNTsZ7zkPaCVa1W/3HT3UiY1kQIk
	7JM6qQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje8xyd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:32:08 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cddf142187aso1293706a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796898728; x=1797503528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=;
        b=Suwkm80SHUVGvmaXPYIZAV+iuflHqWenYMsG6e4mEcHoUbLs9bubwos2fGwkuLsout
         nvlA2oChKxDsgb/USijeHQJ4KIobG5pQSfQywETUnodZM3KcCwU36VE9b/ArJpNgcfXg
         vRM5aYUcJmoyWdne6zBFu1t8nZyrVzLg/rmwvHQhqbNUHRo5JGAYHn4hIIwT7vriVmiq
         /zSt4etVECIQDfE1lRcSfpsLhjXq542xosleP3g260mtezTWncxoe12saDGIZFQUNrCP
         e2C25EQvpdl5J2ozVsHzPfTr6pGuS6b+wwuLc2AhvuFb0Kq+oQENX7N8bsOPz8FZGHSi
         fc7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898728; x=1797503528;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=;
        b=pEvYP2Yz+aRZikTLDlY7+t5Jdqq7GkukOME3HYSky4tC1YzylUDE6kd5jo+9F11/hg
         FejiIkdHZxxmukrI8hHcB4PacY++UFQL5QLKh/bwXOCIGBdhM88KzCLlxAHduTVQP3lI
         kiBfv0DkwveXEv2h5F1fuDq0aEI0bOa4wcdC1g8PmJnDHE6mJUXYL/ty5IR/SmuomGfb
         jm1ZkNyWgCW8EdJPEMcQxSicA6D5kqsSqqEZw3xUUuhvruO21Zr1eUKmlBjmzX1fquM0
         9uRpUYXEvxvspPpTiFDRBhg/uAM+Z4YUIXleuU89OL4ygMPz1x06jQ/35+wYKXtNk4Ig
         ZQjw==
X-Forwarded-Encrypted: i=1; AL+hErGksBr/DGEwOpVa/NKl92ecJocTPZ9sew8FqefNdWBQ7yEtfeTFjNT7l4lZ0mhj+Erbu8wJas0HzXz+c2ML@vger.kernel.org
X-Gm-Message-State: AB4q+uE0duWDwqSh17cFFnkte3Xd93P5n0tld8tunByZ7InwvMdVsUU+
	iqQJoPSWRe+/W57dGCmzRGDN0drtKVHTWBlwQkn5KOJGXfLdXyPx1qO50YSHOdzQz0Lk3aK9xNB
	MwBdkR0Uypyy7ZKND3JWwLxooZG/yVsmkmfpw6ElteoWUqJN9rWLszFUEiGbyEQs3JvER
X-Gm-Gg: AZFdTZcOascNX0umlmUcMfprE6MGEvHoo9r2e9Yw4LyperKz1sGSqgXj1zAIOBGetGP
	LdWyliiTTPiHIIKMNfbTnYzeWydNb888F92mtcwLQie5Y7C2CkPlP/AZMPtFvE094ngC/nUF51I
	PtS/sj3OoZ6S6xPlj6i13L4kQ+oGbTGlDb1atnOQe5Yb2S1ePu3RB5mFuMSTm6dhaKiZ9F2gNEs
	yJJJBCl0z4RNI0sww+Q7sBIizuM7WOHubhd5J6ucvw/hhOU9PyCiJK1+ba8GZ7MO1FWoW6J9vL/
	AA3IV80u8RuGh/eufJohvs6MQliayHDuN+Igng+KUfy82INCfshunKvd6j5f9aIScHEuk+qzvLz
	vU6+ihvW8iFIEsewmWlp93zcEC3RT0LDwuKTCrSECShpJC/Ess7tbGY6YVPJavTsvv6xgjNjAqu
	ch
X-Received: by 2002:a17:902:d546:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f42c536593mr56941575ad.31.1796898727546;
        Thu, 10 Dec 2026 02:32:07 -0800 (PST)
X-Received: by 2002:a17:902:d546:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f42c536593mr56941335ad.31.1796898727053;
        Thu, 10 Dec 2026 02:32:07 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3e0a30sm36925525ad.53.2026.12.10.02.32.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:32:06 -0800 (PST)
Message-ID: <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:32:00 +0800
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
Subject: Re: [PATCH v3 2/3] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
 <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a7fa8 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=-QaCX00PdDTNXrwGeXoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: zLzSxzdI_Q3bJBDlXwGVimU_y-10RUoH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX82lyTIpreIvz
 A3UqM6y/QO1y3s6kq93+YXzQsJMo5rSMLiN+O20gzowosynaQBIpD1PDjR1fePWRjrvVsVHXYBZ
 bSHmm+65jQX92EydqvDmleW442SjQCWYhA4fherziPm2MNVer4Yc++qFLUdrEnQFyhkAysMZOcB
 w9vw11CBUeXhPE21gy4PpfG70GZFS2GavFrwvJ7YBYHthgbgUisV9gtPuJUeQ0DNkpCQ+VWFwQg
 K6SAXqzMeGb95iOlQq/zQqHbLFxEDgQbdJhHAzPW8YpC9dj8ZuA/HWldafS3a5yb9fkxYuqB3dr
 5ICmm0cJalEz7HhIhBjh7AE9B+BJLY78j4aRe2Dzm+swTrko3CqFi6AzNoANSq8fOJ7P6bKJLUm
 LurtQtKM4VCXxARlLr26H9O7beTK+BYtKhPXSzP2NX5Bl5ehj3PrQfd5iRsANF8uJXuqRPXqYCK
 f5prpc1PtvTvhNGcgVQ==
X-Proofpoint-GUID: zLzSxzdI_Q3bJBDlXwGVimU_y-10RUoH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX3aWkVjKRpA29
 sL1UxSY0XWYMnQ3Zeunpa0Asb8bSFkE0iiCGwq258UXRzhRLtCwJuNw1zX9sJlq/TE4ulQ0+NFP
 Y1O6EWE8sGmxZ1Lidz4VIquRbeN1esQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100041



On 12/3/2026 9:01 PM, Konrad Dybcio wrote:
>> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
>> +					u8 peripheral_id, u8 alert_id,
>> +					const void *payload)
>> +{
>> +	dev_dbg(gio->dev,
>> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
>> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
>> +
>> +	return false;
>> +}
> If this isn't going to be more useful, we can just move this print to
> the caller of >handle_alert()

At this point, it has only added a debug print. The IRQ handlers in each
consumer driver are expected to handle the alerts respectively. I wasn’t
sure whether any alert messages would need preprocessing before dispatch
them in future, so I added this default handler, which returns false by
default, to add the debug prints and allow to dispatch the alerts
through the IRQ system.

I expect I can keep it if there are no strong concerns.

Thanks
Fenglin
