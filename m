Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583221;
	b=GCyHCJFRdaUCa+LFY9ro9uMZ65FLhF1nHNLZ3XMrlPPM7fG2R2W7cKv1tZhEbUPqap/t
	 BQGv8Gh8uPFZ7JMO57Bz7F47eV+Af1uxsBvqs1Go3KehF0Ve91FzBWCX5wL1OGXZPrAXW
	 /7WqjAIREjg/Pcs2lS1QU1BGGBXw5gfbnhCjYdYtrHuPBEeNamX3iM5ZCaw7TsDT9JoaX
	 sojfOa6pr6CqqhhrGDKA98ZWdLGoYZ93w89WvwE9lOzljE4yDJDg2C7jNa0esswIonx9n
	 S4NxeiL3xodifm9ivYuIJDISg6pA5IKpn3hUP2oQAG/KiHZkWM860Qf0ObY2zH9EWmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
	b=C5locXZvZameLtf2XSstCuZXP5Cj8H5JaZMvvvG8LtgU2ZDyJlvGsZxCt0gBhm6xiHed
	 i+ctT7YcVdaiHzT/zUvQKyKMiewoFC59j7pcDuTxFvtGHhJUE2Fm63QkUL3l76A+oBW4u
	 lMRFBBzeLjH72HSPBx5KPFI32EStKi21rDM8YKMRyUvLo+Um/MNU5T86LPAPeqZm4nl7D
	 SQic2yp/S1iixcxlMQTLUQJoNUFGsbwCfZlTUpTEErZGO3ZP0m95yCN7yPZzuXZa1atqf
	 v/JjUtdlZIanUdEhUjNcUadOHHPNaTMftFMOJ8z/xphGYPoV3aF2vo5dCw/OiUo2/5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0aAJa9m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMLRHcHl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D94606A68F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D94606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0aAJa9m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMLRHcHl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNjT2637390
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cA067+foT3nkR3qXghLwVZnR
	ywMN4yOtMp9bpHqg04w=; b=H0aAJa9mh7t+a5s9IShAv3+3f8AZuIboMnVSFsN4
	wJTVQMrRP5du8gXYAF81RfQD8VnL4ag0ghoHAaTTWnszfiHn3e975p5XzNw1j8JK
	VXcp3NYKkOu2Em/JlYkWzNNPzS9modDZhWv2iKOhKp/BSsZ9h38LhNGOEfGt+o/L
	LWMtc3YSEuWe9Z9mmVkuBZLwezxFpp3g7S48T7KdLCGtMH86Xu+qzQQGdZMuqsm+
	y1IfbmQXYx7LnCvn9zWQZJgDvd5i16oBDzHe4qlYaYi1W7ou4lt/Kfv2YheA+/wa
	dijZ0hUlsb4I8mzRHwBu2py3lHc0FyzV/JNp+3+dEjHJYw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882qae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:40:16 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so466142885a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583215; x=1798188015; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
        b=ZMLRHcHlAomeyieyB1/RDkwisYeqNQs5QwFDOpjNP6dO6UNUomJ8TX0MsOw9qBgGKJ
         RskG4OHR9drqZ2HAgccCiY+hq1heuDbfccMf/r7elRh6hcDii3cXih0vlWiC+HfYtaKH
         VM6v6Hy1pksu+Jm+8oIw+cHb4cz0toF9ImCR7qQ9h+scoa4CGH/l5s9b851SWHrDMU+V
         NYEd22w1Ltu3Nqpf9relsdE8NyfamdVmDlEEB5dfw+LaIULCXAFI7Rp63vOLbYuvOFaQ
         roK4OJX3KMp/p/Wrvo9Lz2JsrQtJ3fb9ZCuRkU23bRRRZ+8+F27GWczvgMfwtppMWXOw
         78lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583215; x=1798188015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA067+foT3nkR3qXghLwVZnRywMN4yOtMp9bpHqg04w=;
        b=PdlYPM5qNigwoJUzxIUzRmsAzlAm+tjaoFraiqopT2XZ5l56M8TbSM84i23lP2f/5J
         YFk1eQwRKgIWvezuDaAeJ9EbD5JAkHIxjJyraeuzpZ/Xn93e6T58lVvbasbUwzKaVCWL
         HqlenKCjR3ohg2gECKDanILjjh8s9MM1rXmosg5drdxsBK4OLfR+4fN5aHk62BFkKr1C
         UqUNJggZ1gHYoclNEXqsjmTh3cT9fvAw0giuY/mkWqN3/cl9ahXTNVNYGjhvH21GBqgL
         ARlYoJXsuuqvIbZ/kdQbyIgPYjzNMlE/CRWWkmMwKhGLGGqTCbjG+BEbfqoS7zl1jAl0
         NDVw==
X-Forwarded-Encrypted: i=1; AL+hErG6TDQHve7Axpd1b5MwNf6938H7ZEcCc1/H/r7bORFp+nIQSHkBPhuqfvgGIoJ/vKmQ8N07HLKmKK9TBsVM@vger.kernel.org
X-Gm-Message-State: AB4q+uEPJa77jqepsuqr4GP6fI2/ds9YIQaFDVTxq15SW+5b7wIO5yJO
	M8eTahcMxfaMcey9FqdF8FDzbYgRJPlfq/baPip6ANupbYRqwtXxAtQDhHxCQ/7EFN8CKAWYcaD
	72jZFhGzxM5o7h3NzvH8zJ1MXo8sUv24Je2BooOyV4MaV8331jgcTC7q76S8BkIW6f55mTUZcWR
	8r
X-Gm-Gg: AZFdTZfjSN1TmKTZePwmlqblvjSE38tI9zUOtj0xvrRQu0G4LEykfMzGjDdWnJ9FOGi
	ocRErBnnEswbzYoUPH2AwZ3Cv2QMwC14rS1koCxf4ukqBJJ8HAiv9XdaC93P1D2dSt3sGsunxHC
	c5WYc6txAGCPAdVk3AcWCeV1xt8OgbKqCvz45Hmu1zzqbBlv/cb4QsdBHN9E1C13DSxUFdKtnct
	Eg9fhIGUh7EkD1A7vatypNxkLTEnHbYsmkDLUgD82jR/tuqGL58xCsZ83snv+CfFRwBpUAlllsY
	3C7kWI7hvR+LhbxnRe/OtCI7G7DmOVfaESahgzm0I3okkveSBjvl17XMsecFQOeKcgvbBvaSrFC
	7/JPr0xVEat/RpARxXe0nzkYFt9GcuNtNmO5qa0LI5bpvU5PZfXcO4PnRiBYsVmMK7mX57hDIXX
	Y=
X-Received: by 2002:a05:620a:a493:b0:949:744e:12f2 with SMTP id af79cd13be357-94f11ff6e04mr701591985a.22.1797583215246;
        Fri, 18 Dec 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:620a:a493:b0:949:744e:12f2 with SMTP id af79cd13be357-94f11ff6e04mr701589985a.22.1797583214598;
        Fri, 18 Dec 2026 00:40:14 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm225047205e9.9.2026.12.18.00.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:40:13 -0800 (PST)
Date: Fri, 18 Dec 2026 10:40:12 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org
Subject: Re: [PATCH v2 5/5] clk: qcom: add the South-East Global Clock
 Controller driver for Seca
Message-ID: <nn7xkl5q7eaxj7tk4q522cihnvnmiwjj3ow2ibtdjzvpc5xlmz@joqrodbmx5kp>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-seca-gcc-segcc-v2-5-09f0e80870ed@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: nlRY3JcX4m8dC9Egca5ZG79LNED_aPWP
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24f170 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=kOp5AsfOnlXlPjYRC6MA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX94pNVKI7dpCo
 oOmlEqYLoXF1VEl+2ETty/FNTDCGWWRQ0+bXsZC3/83Wodb/PM7LJIWvO3mcAjZTI6VfhXzMzow
 Ds7yXBAxoJVDqkS5p3ZqKRUpsLXC92hUATJ5LqRuUpHFiSd0cPQ1AmwiOhzPd9/FM48ORNOJUkN
 Fke60wWHFDtWkW0UKq9i9XPHjco9hU6eTfBAGEGKBnNF04WhFeqBd5AQ+ySpzItCuONyZjWJrxy
 F4asEb/M5SkYGoIt/UNza6fZv9q8lpwiFi8Sg5V+UiWfBJ1ydQPLiL2+9eIV5c/UUYVahNqg8cM
 kin4sMYkVuUoHEA1gn3JEP9pFcW2GQSwfjN5SpiAYIgJw8USMVz92SoqoU4slxC8b51IBzP0Xhb
 9xY5sQh+b1NeuSHwZAGuuZUAKJgXXIr86LDRuwKtL0GRC5dvtgzTh8dwS+cFDrSCgORwKKh/smR
 3dlcVFLjIRhx6K0cX8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX2//4DO0AkpXD
 n6GLUnzMGn2MjvuVUMzGGjvKMojQVr9F+fpKfswlakilQZULaft0v5DvSc2HzDrQ/KMbgM3eYIr
 zcy99WXL17xqcjw/jPscxsqJCShw3ig=
X-Proofpoint-GUID: nlRY3JcX4m8dC9Egca5ZG79LNED_aPWP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180034

On 26-12-17 16:52:45, Bartosz Golaszewski wrote:
> Add the driver for the South-East module of the Global Clock Controller
> on the Qualcomm Seca SoC. It is similar to the Nord one, but it has no
> QUPv3 wrappers and no I2C slave clocks and its PLL vote register is at a
> different offset.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
