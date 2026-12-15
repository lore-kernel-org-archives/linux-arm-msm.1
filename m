Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347003;
	b=uI0kyiZl8pdRZ3SDysKnTU8GJL+GxgLBaJlDQ//zzO2C0ikr2n5fC2IEYfqyuZauaO2i
	 /za14ypYB3/uLrYm3yY/9KBaEgFruHY8tzSEwIJJu4PWqeSGhSM0/WzhXvTlnBBAiyG/7
	 aubAUE6u3YJQTOMAQTYy8sCaVzTt+EQwYNVP3PImbclLb8kyHiEv7FDWAh0puPZWMRXco
	 Jw9n/48IqlcHuFn9170axiD2Fp45b5D7cYyTqcMuGIe/K+K4ueXd+hzfmyFm7hCAHxPIN
	 +4UG/vwKi2AMC/uVDLGQmL7Khl0NzfrTC+2FwTNgQJbJ57e1VnccSplooH++Blvg/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
	b=g+rtAydymKo4yR/vxrorlOyItoFZMtoCd9Pqek0mZW5d08sZuHyD7SAA+N14RV0bMXtr
	 BIfxvCdagsU2m+8ze58KtFN2nOvRl6nOnKBLrzK3js5bxxdrBj6yc2IHH8U8P+yeXok1I
	 jnUsxX5khUjrKx5wnGQ9s8vKfrSR5pqS2Rvv/qNPQbhL7cTgPSra8ixxb7amtkMxnJhp1
	 NvLMNfICxz8Brqxv12UqUSPsbEZolwXV+5trZ+lZQQQQh0JUKbjYQYTyZihsF3AR1xf05
	 vvlI1o336UZtQ0xiXGXFCyesEvgNJjDkgTfM0m8MRgqMO3iBH6bFtI1+/Y0tc42t2HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FM67ic86;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2xKf5pM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386BD606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FM67ic86;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2xKf5pM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD27sZ2573159
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:03:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=; b=FM67ic86SOa5eZ+g
	rVrTXAc0jXPB3jVMsweTxWSF98xK9vDwxze6s0e69eQtt7bTIJZO6+EgytjQLAwL
	eyE9O8EeGPbA9tBt6P4b4dIRDxjL0erQp2LBZTIWeLCnxlGHuv6fG4s1h0t+U5Y7
	CloehuwG9KHvAs74iTzOXnBSrxlvpOIGxgQyX9LDgLewUbs8zuqXSd7wkGXHbHLf
	T1rLxePmpqD2GN74CCWQ4xX4nNDEEdg0tspcne4sYkbcwAaixzVxZkTVCHa7eDjv
	YC/fVDe0hnfXMMEHyYWR04vAVw6KZQ5yDgUuDVRehwT0NzRiE2vXIIhLH8tCTLP/
	i01NeQ==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42hew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:03:21 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71c12c1eb3eso14869eaf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347001; x=1797951801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
        b=Y2xKf5pMFkEWKYmyYjV8a6MfBy0cLJp6VdBXGFHS/P8d2d5/S+A2qgM9LOFelGctXR
         dtBAxtbWqzQFJXDWdwAtwAxt7OuXlmzHDX7Pj3cuRW2rmCuixNSPoMCDjSCYR6ZcH/Um
         fpSmoALntnzZYnyO3zegywiHhjfSRvgB3GXWGjR3ig9vWxYLbdBV4rWxJ4ZErMF1/dTd
         OGhTb7tVyEDd66QTb6lwfOHJVbPa5N1tsUMKmPkbDkTrt3qDK5xtLPOCaHmrU3GZkxmD
         pMG1N4GmT6kPvJQwNDgnxeSn6kj4U+/rwuA+gPlj1C+6NHZUG4531pZh2zFPHDenlmuD
         jdRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347001; x=1797951801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
        b=CRJ4vKRlEmV+XmnuAGlYw1l2BgzA/BjnV4aPRwDkwadI0zeP2ivRCYoe9FgDzsgQos
         gXJT6pcsiovtyaeiQqakPpRRoix8TGRXp7avchkYPspJq1BusHQ0VCHOlGH0BK6Ou7qx
         3g4G5j0KAoAPM1VORCzCEXdjXj+EoeaLnX9A/kSh6A7yxa93pQJ1gbRyQ8fQnRXhSkpu
         Ie7rshsk/LwclwdJm25hRfW0qJfm9HZObYjyZ8ytQh08uyp0lp8/+EeNWJTtTRqC/TlA
         h3Nu6hrrtnRZfZCdLErNnTF9pjIhJcRO0HV1dVamCCUllZ9j5CTvCfetLHMbfQsas3gT
         Ap9A==
X-Gm-Message-State: AB4q+uExuXtdg993zKa+RurbnlYuEYWuA4rhWTDeGFIk/iM7fYC8VS+L
	HPg1mlNOPA1IOnkfviE5FVdt+YMGOaLHwAPjwi0ybM4Sj0hIGbN4cK/s5XVtR+S4uXmwsBYKgmV
	WxkIvbto5zyl8uijM9fCeRyDb0hOzUFp9qLE4UwUpVQC33m1IUY6UltkHgtPc6KcRwSbx
X-Gm-Gg: AZFdTZdC6N161O91r6QX6lJSp9l9FDZ/PEAIcWx2E9645hXro+AciDSAPbeC/JgD6KG
	ljePXZOYjQM9h1wgVi8Ofgw27MIrsYANS2kNFw8up1XSoeexpmQs7x7E+eZsHnbbYcWPcphG0P+
	7pC7EoiW0in0pcYYnQmb/IPnjDDGuI1v3EqEt4WOfzoawA7PgbPPio/I6N62L8uIM/UqS0GxPbe
	p6/hB63ymmFnrbqzlVE/IOLmvL0da+0/CB+ifYZSS1hQozVduVok1PLVfkqE6ldiAqMT1D6K/0w
	Gx38pbCsJ9eihN1ul/F004mGzOkDpbXFnkG+jF/eTCGncwUNJT9vCLsvT4Nsf7GzTHXIg+3idia
	t+WimI5D2/vNj4D0mAnLTEUBjpWJmld2WzqaM7Ut9q3TehofjlCUaDxlZuUku75clbcdIcfo=
X-Received: by 2002:a05:6820:338a:20b0:71d:bb09:6578 with SMTP id 006d021491bc7-71dfa16084amr1900211eaf.2.1797347001170;
        Tue, 15 Dec 2026 07:03:21 -0800 (PST)
X-Received: by 2002:a05:6820:338a:20b0:71d:bb09:6578 with SMTP id 006d021491bc7-71dfa16084amr1900154eaf.2.1797347000480;
        Tue, 15 Dec 2026 07:03:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f9080sm70888466b.16.2026.12.15.07.03.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:03:19 -0800 (PST)
Message-ID: <fdf02377-b229-45a9-aa1b-8ed2f06e57f7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:03:15 +0100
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
Subject: Re: [PATCH v2 06/17] drm/msm/a6xx: Rename "gmu_mx" power domain to
 "mxg"
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2156ba cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=51HODuyaohO2EVbHQWcA:9 a=QEXdDO2ut3YA:10 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-ORIG-GUID: MxLFPac0bM6ZHQZrVYCD5mkqy8_4JNDO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX8wB0WuaDu87Z
 UBz+uei6BUJgM5OzgYhgV0cMdlmL1kZwoH+C7/zyCzkhsij8GflIS2eBdnHIlzjx/3E/LaIdIPK
 6cM1hiYyzzdRnwR4cBNp9XI31IZWm1c0UhD10YJL0JeCFisfr9vw+L6Ha1a4ClIHYJfsp7v5LLy
 SDiN4Z5gWTOkVbruEnHZ9kg38uCzHSRRo/lfQmEQBISshZZ4I3/NTYXn068dva2y40p4SRBDXhJ
 BDy1PKgchuJ6c77AJ3FtMN2awgkhMDu5zoHWKw96uLsZkYCnauiWMRxfNGV9AIs5lxYMHMnOUpT
 2nltdDuU7qZ909kJmB+ZWiZw/DumOwJHH8aGCtrRCAwhXGA/SVlD1NsOCV0PYhS7vof6qIJj5/7
 1Y9w2z63sJiSWspNAEm751/JrKMVQcjxb3/Jk+rbeeg9oDWmWeA2MNDPWTJPVxjyE+NB6vxdFAd
 GRoAtcYjogEl4TCwaig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXzRiHDNW7pKq2
 J4xI9Ak02OOaqrADTY25OzEpTk6MLH9BhFJK1QSh1DDAdzLspKnzCQR3IfPKMV9jggE8FSaJZ1A
 15fxmDQBa3PC7k18c2XsbHlZFub6L+4=
X-Proofpoint-GUID: MxLFPac0bM6ZHQZrVYCD5mkqy8_4JNDO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> DT bindings for Hawi/Maili is now updated to rename "gmu_mx" power domain
> to "mxg". Follow the same on the driver side and also update related
> variables to match it.
> 
> While we are at it, add DL_FLAG_STATELESS to mxg_link like cx_link.

No, the commit title is "rename", so this must be separate.

Konrad
