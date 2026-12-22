Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930223;
	b=bCfxgTrA4hvptjo5cFVn2r54e5h6Bls29zHO8JSdCuKhNhArkjBggBvlWNXj86GVmM6E
	 FmWzjF9qF3TrG2gJIvkD+PO2bWCiyQtnKR1DdPHc0w4EoYArLuq/8WZ25HMX+uuAPcT+m
	 hzYhZgNTK7hkUueTui8aUJZ6EqBAEZH4P6JoKVWv1xR7hJEmL4nqNmoZRAYJviL4rGCi8
	 f+JB5adLOsCUjetdWJgn7nQ65SYirOpk/WhLb07/IlSGwYQqrq3GDNQ7UAvksbL/PkNhL
	 zecBOfyeButsY1ZpdDACkyl3ciHB1N9uKTWxQuuS2D+QU6V8cEmcVOKRdOtLtJEk+Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=;
	b=gt8/9Pzi3vTb5xZpAeRCY5wFwG0BOQEdh+RDkyIZ/sjr5X7l2rgDtgsrsUC6d6Z6MbXa
	 IPCS/MoY3HLSbYx0/V/SECx5c32uRHspBGgc3b1hpo0xr+zU++5SQB8FxWOQjHRBS9zpg
	 CRNj/YsCs35E+QWVNd5OIwGA3hHjSuD+FqngELSNPQv2ZEufYVheCQzwmywbeb0utyy8Y
	 2hyAqqvOlUl6FI57SW5R/gwGyL7HRGJvcg6+BnMLo8jMwpBb+cCVuZHq/GEBBTo4pUDi2
	 /OFnbb3IQy8bGqBt1cS2ljpQUcLnyTLTBz+Ihd29CaBm/dovWbfA9wsbwnHyXODFXGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QOfvtwUy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJgeQS6S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF57606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QOfvtwUy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJgeQS6S
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VBwM1464804
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:03:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=; b=QOfvtwUyOrP9RQyq
	77jVTymPj1A6FgTckqkv7+P/W0SNA9MqYDeJwa7XhSuHKQwCsr+i7A5SITNtJPDJ
	tb/Irp8vqAlzRg+hhHlvPxijRa2+hnfnpcqEVWblXuGTuC1maMCofljyC6tQH86V
	xe3AgzaYDHfWnH187GkOuxPqwVq/XeCBO1E5Mufd+rdN9RlMMNPfr4oskE/1UYEo
	fkDPLtcoln5xWTHLa+CgAFSK2cajLR3vEEBpJeId0HuSKBJ8KHVy3OgbLRrScJY2
	loxyOqT4CQmgVbEDn+eNaahyCIvsfyJwEE5yliljSt+4VqJv0rxa7mTnWv7lS4qL
	3fyq1g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s3nbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:03:41 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso756330a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 01:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797930221; x=1798535021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=;
        b=RJgeQS6S/vJxzuqKvcaCFrQ80r+a7XI4+HjIVsqemXUD++0r+j7bSTR92eumBM6utL
         4VGGDhzhFBdby6kg2pr/lwqs0y2DtVK+XlIua3lY58kRaDygzX84rx3zQyYLfLrihDL1
         sOzA3tJy7t75pwfEO6NYQKPInGIggwX+sZazPqs3D6n91WPR7sR6HDGI/Zu3D9TyqFMV
         H/i9eNRHzN0nP/blwxf4VThbHIAHZ7r/JGJHDMGwgcBhabobhXt2Qojjw8n9ReWBRx+2
         Sfkcsjn1+W+HVgE5829uHxbuOM8wekDGq8xL60xITp66qnpzUIiJmTRUMeYr9vsKBZTz
         /law==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930221; x=1798535021;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+KKc5mCPdIhG7BJmdRYsIFnPKQrwGg3WyzTFPXwHRs=;
        b=hoPcApV4HHV7O3Y1gas1605ByVAwOZ+D2IYJBR19LgCbYklO49xPKQmm04LIeO0BQY
         IYCwcgZ9J/olQ+N5B5fBPI2EzmD/EWXCw8pEr8JDRJrzm2Fn+IuvVZ2dd1hyVBUPBUwv
         al7vr33dn1Nsw5jXPBNI+F7gidB6o5samNb6sVo0BftTmfHKGy0OC4llgc2jU1ALJTfW
         ndW+7KZObeXvGMVA/Pf7iAcXV9VLUsJULJ8efyBhwRN7WK9OMUfXFjxaI9daBjaSV8E8
         pwKJBVkZvs4M4hCW8b4Sg0/fMhKPs98pb3LqC4hvBLgh6zXOSz0Pwq82Ai7hgSkD0KE5
         eHvw==
X-Forwarded-Encrypted: i=1; AL+hErEWBVHyJB//DPXHAYnTX4+nZyR1l6wjTNXTU+sANIbfU8z8FJdE3y/Qy2EiBXLq0yxb4G65vMNFAnynSPUo@vger.kernel.org
X-Gm-Message-State: AB4q+uEmJmvP55Rgu3rKCbO77E+4WAOK1G+LO892aoGBIAGR8MB7ltv3
	0R4v49wjbyeUmZK4rp4FdQ/zBiaTrfq/+KCkqmZOKJBVSmiJv+9bPU9d/+ZxtMPtGGGtymjAk1k
	lcFATltrmtZzHC9etsLmk/1fy0q+KNr3Pgb4dgHDpLGrEbOcbe+YG1wZbZHaEpyLkKmVN
X-Gm-Gg: AZFdTZdPmiwfawjJXt+fdO/gDFxXqJ3IZv80biG9a94PdlK6LYvIRhBHB6bPtcyjxcV
	p4pb3tXR9qxwV8F/Yb260gqm3KmSQ6IXeVBGVPSH7xlR735Y4MARm/K1MXzRZrRB3vRuwXd1Ode
	zAg3Ew5WQ7iwR23XjS1CBAqebRn8ZXaPPlAmSH3nta9P933sy+thvzJfUSre1V0rY2tLgq2VR2o
	JWJIAC+dVW8R+T1+sxFSu3uiL2mvYJy+Fa8mkzT5DivXhYWm0V7HVaW3K3bio/vV7sfn+pctKLb
	CH2jOZZrbHu46bBEcc6vpcvuLFzvwDUc6cqCCTJe4lq4WPcYUmhm99z+i7eNb3O6gw0MTP6960S
	tLRyP5lBP/uS71FZyBEAJAR78C4VhhpQq8qg1hiwDjIhqF863l2y4UiroUXNHb8aQVwLdlKLu10
	11hRnuhd3oL5+R2sLRJwDonI5YQ90a/7XAt7n109Meaxg=
X-Received: by 2002:a17:90b:224c:b0:3bb:97b9:981e with SMTP id 98e67ed59e1d1-3bbbbad0c41mr1298130a91.61.1797930221111;
        Tue, 22 Dec 2026 01:03:41 -0800 (PST)
X-Received: by 2002:a17:90b:224c:b0:3bb:97b9:981e with SMTP id 98e67ed59e1d1-3bbbbad0c41mr1298094a91.61.1797930220591;
        Tue, 22 Dec 2026 01:03:40 -0800 (PST)
Received: from [10.239.97.76] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm16665626a91.0.2026.12.22.01.03.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:03:40 -0800 (PST)
Message-ID: <0a09a2f8-0891-41d4-ac0d-f615d210af0c@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 17:03:34 +0800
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
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
 <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
 <179789012905.70409.2633453802336073439@oss.qualcomm.com>
Content-Language: en-US
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
In-Reply-To: <179789012905.70409.2633453802336073439@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX7qTFfOmm8KF7
 f2NJ6xIz4eSRUGl3zlTbnrPUi9WMJwyt40OaCEaVMneAvJmOS5rjYrRMQ+NW9X9X4R326r9tkrc
 z2G66zDoKCynFi0/APAjkvM2DtXPdm7SsVd21AFBUuKiTdPqY348BJ92msMmdDnm4VryXgJy16u
 mNi+GwqdZEUtEyHxGAj8jv8fDiUArbohtrDsLVXeBAZWwI5piJJS2eI6vBTsQ4EXhVh1v6xvdSb
 02QDdUBMmaKvSJN8ZRnloZA3szgjVowRXHApwPk/cnVePAkGUV7e2ti+V38FlbXKRu9eeh5KqU7
 5HZfWLb7+ROzGJ7OsHhW6iZIm03WmdfG4o3v0T5HZ5kby+Fca85aqG85lOaGEY16nV9ukqTtkRJ
 ShpaH9fqoj8pjyOwNjDI0jKsvwuPEiJ2Zm36FBqUhplVfT6Pb+igQzJooDDChiVdP1zdlvDyZaH
 XPvi/iVlgv2+cwD0nlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXzI3xEChGVFZL
 2hB44uWh1mpRWcSUN3QkKeDjTvdLuw2cQpeSQvI0ga6PTHHbw7NUK9vVzHRj3dNWCwLo11FpaqE
 ryZ9A8Ktemwy64zAWQGQjB4rcuzcc+Y=
X-Proofpoint-ORIG-GUID: WBmM86I53BeiXOLaxXUQTUCEqJTJpsa2
X-Proofpoint-GUID: WBmM86I53BeiXOLaxXUQTUCEqJTJpsa2
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a3ced cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=H_gWmGzT3WZ4HUBGE-gA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018

On 12/22/2026 5:55 AM, Tyler Baker wrote:
> On Mon, Dec 21, 2026 at 05:25:46PM +0530, Nihal Kumar Gupta wrote:
>> We did not hit the strong-pull issue in our testing. Could you share how
>> you reproduced it?
> 
> It's just a stock Hawi MTP with the sensor on i2c9 at 1 MHz. It probes
> and reads the chip ID fine, then the long register writes at stream on
> start failing and s5kjn5 gives up on the init table [1]. With the
> pinctrl patch and bias-pull-up = <2200> the same setup streams [2].
> 
> Were you running i2c9 at 1 MHz too, or was that on the CCI rework?
> 

Hi Tyler, I saw a similar issue on Kaanapali and Pakala when running QUP 
I2C9 above 100 or 400 kHz.

We also tried to configure a stronger pull-up, similar to bias-pull-up = 
<2200>, but the pinctrl driver didn't support specifying the pull-up 
strength explicitly at that time. Maybe this fixing can be contained in now.

The issue only occurred on QUP, since CCI bus always has external 
pull-up resistors on the board. Thanks for sharing!

---
Best regards,
Hangxiang
