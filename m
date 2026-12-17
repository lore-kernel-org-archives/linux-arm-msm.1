Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512424;
	b=lJE+nVDofzpo4XlwbYl6l8BXvjyBBvJqb4Sj6aYKDpJlKq2fS1ya/MNSiwo/ss75918h
	 kAoBeqRS4Jpt/Cls90QQLJqCyRk37mbhfMrcffryfXlZkg4KCITolKWY8P2ECjW2+gmoH
	 1akVI+lqvCTze04Mk24CFKfroL8ZuGt7OiMmta0ceQixEAjHpZoLk+NzIqqVvhLxDz08v
	 JjvhU9FlzxmVaUbjfx2NrtXO6uUPHrwAyuDNvFAox/Q/uvPDIz7pcAyyZDkp78AiBoVBx
	 l+QrEp3lUZkHjKvDj3qmJB+xvCfSAWZ5DoaaH5CH9QrmTzfYJG3n/1FMPKM6PuFjmTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512424;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=;
	b=lytNoMFwwNk4ivNiglrUL4GUJEKFm2WTnw9s+pY/X1+b1E43y1SRXHM4w79zWpQda5YU
	 UAmPXz2K28teGxHA9O1+QnxwrztCAzssM47hdc5W0NQH2ledi0R8mwMsr2MuheScJg/oJ
	 3ji3GOHRedRa4SNSagGmK58AIzv/AV9mdqbUQey98rxxi0kTxJZMvlAAowQ1aSDKNxKqG
	 v6UrFuboTETCJ7NJuVdHALTZrRmYs+XcxVSCOtU/QrhdLyO+8wy3XSLps1h8EB3mQlMKh
	 BY5KF92fEFBo2Hr23O/DvYa6AeN+WQmoWP/NtM2zRNjMht1jPxXcNYXbii4gI99fz8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlM0ZhLK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTeunShK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14A8606A32E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14A8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlM0ZhLK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTeunShK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTME109753
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=; b=ZlM0ZhLKSBWCHLsS
	P/LNhby9RD5VM3aby6PhSSFIxHg2PwOXx9EJx3CQhXo5wgGF3wvbkLgmYgZF5xsV
	hCh8jzBv2xGuDsBKbSEMCz97JmkocQRCJPIKqUtMBDGTNUA13vsXpz9VL/8cTx8C
	oPfMoCO8GP/DCBcU3rjJKlyzbbrVnnvZyrJy+ZoG9QjEUSpnyc3avKvknyAeUs9Q
	dadQmJY+5Oa5WwtSWcSN6JNY6pKdBUymdYIVnVie+AFt4rPw8HlX+s4LfE8Dsxr4
	ra/HbhDH6Z07wTGisRP/DwVKrtC9nnv4zulwZlH4aOS5CEjdfJi5ATgx3Sc7SNYG
	xO9FhA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0egs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:00:22 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f5dd405cbso1976171cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512422; x=1798117222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=;
        b=OTeunShKf3OYfXGrf0ptrp1HTyTEO4oG0+fmTHGEY7YFQWXl0VTLmVaDO4bxos8xHi
         iDWNCj2qhAI3vSbyoPGWdAsvuksWCoEYtLoPE4oTLtV/KDkZokFYk1/KbkiLsqC9kwma
         JKhSNo9zOdxJpa+Ba2v9zDDkTtkcJAf/Gu6eWbKuHxaKqwdEslXpWzMkJTIoyTOzGoS4
         Er2qKrr+YJFm2FmMer1/fJXrh0MLEbtaKovd3abTOB9HC9GmyxXcWlx4ceu0r9oB4TDP
         ++/l4oabB7lvB1FAF4C2khn/BT2WYWMSZc0vikEKBnOw3AzubBBaBDvZ42qxVC0UXXjm
         XQIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512422; x=1798117222;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=;
        b=sPLEF3ybk1TYdcOboO2+ojuuR2P2Ezx0MKGfvseWFIyo08f0hMs0U3tUT7SOvbOAYQ
         CY5mM2qhAJzJj7iE4WnlO6VUQFb0iC8LiUpbm7a7dESlLfj9a8IxhjMX+GEGqokRnSft
         5DsvJdZR0si6z0Qj/HC33rV2C8n20Q6r173cGIEHAW1ff++HWH4bhAlV72+MBf+uwX6P
         XIaq3AO6MBzo6Aq69ENZfzbMKoUSVeR350RKNJF8vPgAcEgD1O87Y4dVEvUAKfvZZYWU
         kPNe9ZM2RqVjFwhmzuXk5HOhQ/rOYTM5lMcO6mH/VLd3PURkB3PB5KcvEyjrOoDBquTP
         WdGA==
X-Forwarded-Encrypted: i=1; AL+hErECJhy0BUHtpkfCCZHjbuIAAt335n9cAw9dURIvZREtC1lPqDF3KzE9QXOnyHzzpw39dvG+cJvfWvMzavr0@vger.kernel.org
X-Gm-Message-State: AB4q+uGKXV80QyT/kH4dQ+ZnjZt8Eid5M8yC7PMyLTufXQ7u9WlxJBnE
	yHCcf3Rt/hHpOGVAPH1HFSvbypky/u5WBBz5Jaz0EqO20gVlLgEOVpO2PrWCoGcEF7Gwav888T0
	bNAlaLGXLYdexordvaPw5NWTPt6JSBnWtdisuGi00q76DmgZCbnALZ48350EQxykXfRrq
X-Gm-Gg: AZFdTZfowPKNUVO/BawwliVhgyvWshcXrrsMqwlaItIcCawkMrELmMXQF7SjD01e2Bh
	m7mexO0PWb7OaN07GjUR05WY06/waFzwHsLY8+S+Ze5ffd1qsmoPgAHK5sYJP3nJ4lcVzxEC+Zc
	2Gb9C54HEnZgvNFHt4/UZytWOHkoUrsEXTTILH38ImVv14pG9QtreoAwt8M2IxVCAAmdnWb/BVd
	uLbTdkYesAAlLA7buPdJdDZbFxBTXCJKir9iNuOD4ES/BHd+8Gfs2l7zTpkO8gnIB7OBnKzyZbp
	BfhYGm8CosQf0cf+U2wBih4Ec3ahdo8qVFPYNke3oDg9De/VaNSmBkzzaAl6ygkTuZtzacXUr2B
	yn0Zo+FtF7F/WOW4a7XlgORUTqdlvpRWRdTXrA0e7Q+RychXKPUgRR9fFIV5Jzf0IokEVOOy6vt
	FkN045Qw==
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr27457031cf.2.1797512421748;
        Thu, 17 Dec 2026 05:00:21 -0800 (PST)
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr27454021cf.2.1797512419799;
        Thu, 17 Dec 2026 05:00:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f0030bsm167536466b.82.2026.12.17.05.00.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:00:19 -0800 (PST)
Message-ID: <099684a6-d121-4814-bf8d-1b6a5ee832ea@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:00:16 +0100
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
Subject: Re: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Gy-kHJvx2JrU_vluyEPOcHOWlYo6-N8i
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23dce6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=MGFXocrLrzF6y3C1hHgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: Gy-kHJvx2JrU_vluyEPOcHOWlYo6-N8i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX77hk6bFZ+G2R
 U3SuYDwpEWGtXAPrrXKlYd/9ps71fwAEI9ac7Nd0yoVaiHnuDm+x6I7tEdfCYEvX0qfv0uuvaLx
 6Aqie5LAdJ6Y3AY4LFmAPq0ozGtMUWLzjZAeIK4ieVlrs4OV/k2G5VPupoa1TBuspp0x4lSaIhO
 decBENOn/ZherMVYqLvE5vhIp2vfH78kHw4rllVAm5Ko5xvwdNV5Fd6OVKXltZAD/OpNHu53J0W
 6aYQkfqB8kj+g/p16V/aYsHmmuNt8f73TvV6j9u1hVYOUi/MRcsX4TzU1EXIv1gzpwwx03SBFlX
 9qEDdGvgNTBZszEeNCFgBspfPPj2Mj1628KoF6Ix5DcDJlP5spcq6IAuFDa7ghWDoxP7BizB8LG
 +u1Y0K5MKFmmKfkkrNO4oyndC+7HkQIOt0sskqb/sxo1S9nGjjtHl4FTQX3mdbKTVpTY49dLl3/
 FzA3V/UtAwjZFOrCtSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXyL9SSeD7znox
 wy4ha+rKSlgPlkxH7Nc2uKhr7RbWJIm8fciZ5UgdI2cLvNHvalaMfWHtCx01NPDAw1SztSW5/RJ
 c8x75SV9KH2CBBmciQiCXOPUwWl1f6E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

On 12/17/26 1:44 PM, Dmitry Baryshkov wrote:
> The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
> device trees, but defconfig doesn't build its driver, while it builds
> the rest of CoreSight.
> 
> Enable it as a module, like the other CoreSight drivers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
