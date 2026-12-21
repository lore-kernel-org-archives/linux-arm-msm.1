Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845649;
	b=vWWae2hj62p0+xG+7q2zZxYOK8kjK/zE1YwgJ+e5sIscph1NZG+j9YMbR1ueVCxiKieH
	 F+xB1gQKpbjY9Uhc3eVpnkRY8f0gXTsxIKngJGDZ7XVMhCqz8vke0ShglaYuSlC/Hd+6v
	 FK2gZrhZoxKpzuOqr6K7L1tbGXVoUbMrqmP1H9Z0FbuGc0sZBVaN3EGaR8Lm0i5fShrtG
	 aBsmVRICkTAUrlXPRFzA9IvZg0aLY2LSa6av+/+Z0yRM4NCUcdAmmTiiUFZNrTcJZi0mZ
	 FNks20ptkkyYI8kDJF2vAO8GTaKAFw369PkIsz9mkadLTVdRI3ySViZGg7SamEBzPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=;
	b=J9E7l5jk0E8rUrbuV0kaZ5nx3yK4e0yfS0NbrU6TJRB0n6O1c4VH+mB4/9SsSRAaaXg+
	 bB6tjzqCF2RSeNgMvcnFro6MccBmvftb3sp1jLLBmxLzUs/kFdC/pulct0jCBwHGU0nlx
	 Mfq54IT6/mUHBH3H2zN4+lCZqLpB0xazKMb32UBO91nOCNAj/RoEHhV2cd7t7VQ0o0Zf8
	 W6os3R7BHdEp1kYxV76nEwEZppNc0RWykCBCujmEBNkY4pfNLWg15c6WZF7Y8xI2cl0K+
	 9ujLs5iIbuo6dzMPDdrqOACIEbeTIQlQNJ3ex7Ar671ZWLZ7G7QWaimxQTrWz03MNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J2pGEYO3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0h22PM9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A927606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A927606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J2pGEYO3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0h22PM9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pjE5530554
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:34:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=; b=J2pGEYO3n9TAE52F
	jFgfwdOjeJH92TsX8H7B9MihugfgOUFI5Z20cHlqEDYXglawU37zoghk5pDGt9cU
	OMHqQScRNV9h1NgCWBtzogYchjlXaXEojskn6Ze9MxuoyFSszev1qQKyTUHRNRDg
	GgeJ8+DaXAodWKciMA3t4vaeqk5znhnVY+UmyIEvWr19eE6JkpvoHx3VxC6bxyN5
	7ftluZaXxFuhV/ajRdc66ZzKnjI68103YyNxXCLxBzsshOL7zPsI18ycbfGQY/zg
	j4yhQnt/uCJR168nXMNC6USGOx29oRlbcPBuiSQ+uuQO47gOvN0zrYGrI2MuQ3fn
	ySAAdA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgk7d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:34:08 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9247b059404so6376556d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845647; x=1798450447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=;
        b=e0h22PM9m0J912FRa4oLZRZGFlaL05qSHdAK8gCQmbcBHMg1s9zeAZ1o8dWtNRhvMf
         h34L29VNG1H8ImCQIc6QSdwnnvRappgAeM3cqzs1EwnK4+xcT8cOsyZH7+QnUIZuSrRW
         D2uU9EVhAQHomN7cf10k+QYrMfakIJi0zqo0tjF1ss19ZzBVQdInXt86K4bW+5UvbHup
         WO8mTGrtwR0uchV9+qYfPCZh2eS6kwphnC5QDaV8uiaLbcA8RSjt9GSwcehuv8f6MNHh
         N/QMDOA/ft00Pdi4b7xxwlyOmKYo+EuorOki8pFgfbG/aHmLTM4llxNhsf5yKnKjUeqA
         Nfgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845647; x=1798450447;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quRD5woKCA5BHzd8qMv3FA2izuGDjNov7EIxjnld7Vs=;
        b=pis/hpmWKYcl34YjQP+kZff+2UFkyVjpELoSGg7tT2LxklfIZDlpbQ0gahh63v9y9s
         FXE9sr/KFyBDCx1V3kI8NipcwZQaS83jLwAvklpKNJo0zcnk8rKu9yToHi35ox3ftLgH
         lRt9CTg9uvp/wFQdaAB3ue+bqrFXmHbWq1J/Yr8TtUBfxJxMrzezpgHsG1wl2IlWvzcW
         NkA+CjfATzXnaWC4uIs5pEZ0ddmuk2c4W7ITRxgILbVLoINIMbgDTlfu75sk3yJEYX/z
         q5pThtBFqpVHn7wZw5Sdw7FGRQTOju87RKXMC4km2SoWtXhijiTqTbNYlEmTMmE4PFu6
         udUQ==
X-Forwarded-Encrypted: i=1; AL+hErFhOlzGa/17TETZWPDyClSndSxbeH1rQhY374eZqnbHr0zNVIekcda3VRHXi4NLm8u82gDwsGyE+4/PD6hV@vger.kernel.org
X-Gm-Message-State: AB4q+uHeR+tqpkCYynsQ6A+mWbYtygTUsuJeDZ6YuVW8/v7DZ/I6I21N
	Or1pHRnofSKiEVNqg+nO+xy8daOZXSwSk+ww93QUukwrHXlx47F8XHIN0L+3KdVE7rqAe8ngBXD
	5SnllR1QfHT06+ddZ8a7HVvo+iqOsXY/TGUGkqN74lN9+WT6HVpRITIdwRjEctTQ8Fv5z
X-Gm-Gg: AZFdTZe4Gdvw2ZEMD2Yf8o3cwV9vyeQKJyEDGFJIi6HY1ufyWBg4mJEz58wP7ULnz/p
	62N/dOjd7iO75bPofZK3yfcpPVEpqq8Ue+rTqtgqKDz2lF2Q62PEJOvZJa47jI9oq1kQ0xt8Toy
	9kaAg3B21KlkchkFk37q+LO0ToyMXXmIWKoRje3ftbZAS/Y5as5jQd4WOyqygyH5nF8m/7m2X9k
	hkUTKRncFaWUDrzoJ3HlotkgLOKbKSOWf1oZ+bwnNd3jTD4mN0WXV1vi+M5lLlxEc8g8jATVcvl
	t7MSCmll8YZqf5LbfNjiUt6E5vp9DF8oVCU/2qPM7NEdEk23R1bcMhSvZT4yctHVwf/HApLcY8y
	LpyOD0fEvlylJOKLy92hP1b2/vDkNzMQmTsWoGuyWPDxDkikfe8I8hiUdhM/BZJrwZyLBwP9rza
	VOo6ehJQ==
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr123965451cf.1.1797845647585;
        Mon, 21 Dec 2026 01:34:07 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr123965131cf.1.1797845647136;
        Mon, 21 Dec 2026 01:34:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm163076766b.73.2026.12.21.01.34.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:34:06 -0800 (PST)
Message-ID: <97a6a70e-1131-4041-93b3-6ae763c53a14@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:34:03 +0100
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
Subject: Re: [PATCH v2] ARM: dts: qcom: msm8974-hammerhead: Fix the IMU mount
 matrix
To: emcp@enser.io, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Luca Weiss <luca@lucaweiss.eu>
References: <20261221-b4-hammerhead-imu-mount-matrix-v2-1-36ae38048f22@enser.io>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-b4-hammerhead-imu-mount-matrix-v2-1-36ae38048f22@enser.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX2BcI50Zz2nck
 svqrKFtJunX6eGN7zV1TVgn58JNYRAPTb1aI+3MX61hVQqL5N1KwD0cV32dCuZWxtATYBTcWc1Z
 qSpjSCo9nPQ8hOJQrqc9kIrhtJPR6BH0t+FLgfRfrYoXMkgQzmTjhjf0PbH554x4Vmo1a6mwJEu
 arw8rZBA7uznii2UMTWVN8ZIrXkkrHspruDex3g4UuhYtbKRkm/4NGGA6gd4RRbjrMMpM9FgVW2
 3a9Mc2FlwXBJE03hKlSt9ysqVirxXrlT3WsFBGS0aYj1veYPI57oP2KHSkCsoAhi/N+BWRfFn8u
 Yc5bmZ7uRD0tk4WBFIhJ7b0o1krDCe+nOLIKm1QDjWto9YVvDSYz+n8S8DIalWSaPJe+URzf7E0
 qSHRAreawyp5ETcxNjLJ5Fe4otbgue+aTI2i7pvVoaSn8iaU+M/Hk8Gl7QPe0xegIh0sV17t1zV
 /pgykwJapYmYkwmmQxQ==
X-Proofpoint-GUID: wAoLol-sRoet3IzTc-4awT420480E0Ls
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX5Gt6PtsPYroV
 ODYVF7Aqkh549qN4smpy/W8PlIYRqJDQLoFuW2RiGEl71UKC9lVaciUio1E4eYC1TJ2wt4eiSiF
 p6TjtR+bzMpGAaQKTT3xzElsnvKpv9Y=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28f290 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=qYO4zHMerp9Cm0pJfPMA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: wAoLol-sRoet3IzTc-4awT420480E0Ls
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 8:49 AM, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The MPU6515 mount matrix is the negative of the axis mapping in LG's
> hammerhead device tree:
> 
> 	axis_map_x = <1>; axis_map_y = <0>; axis_map_z = <2>;
> 	negate_x = <0>;   negate_y = <0>;   negate_z = <1>;
> 
> that is x = y_raw, y = x_raw, z = -z_raw, while the current matrix
> gives x = -y_raw, y = -x_raw, z = z_raw. With every axis inverted, a
> phone lying face up reads -1 g on z, and one held upright in portrait
> reads -1 g on y, so userspace rotates the screen to 180 degrees when
> the phone is held normally.
> 
> The current matrix also has determinant -1, a reflection, which no
> physical mounting can produce. The vendor mapping is a rotation and
> gives +1 g out of the screen when lying face up, as
> Documentation/devicetree/bindings/iio/mount-matrix.txt expects.
> 
> Tested on a Nexus 5 running a 6.16-based kernel with only the matrix
> changed in its DTB. With the matrix applied, the accelerometer reads
> +9.7 m/s^2 on y held upright, +9.7 and -9.7 on x held sideways, and
> +9.4 to +10.0 on z lying face up, and the screen is rotated correctly
> in each case. With the old matrix, portrait is shown upside down.
> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.

Same as on the other patch

Konrad
