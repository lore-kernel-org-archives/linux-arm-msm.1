Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287410;
	b=LUe57TNHfNvJmhkRY7DZLE1J+GFIJk/vjDHo4fOyiFLpaEIF5Lx1sZHQHm3Egsfxs+ra
	 WMrhtQQnEdGjZYztapdlDJddAOvp9j1EZtizVrlrsnc1igXKVdsf16bwq80qitAX2C8iW
	 SFONd4Aa0klEOm3ES1RQ4Hn2zJXT4nFbW0uKq3cIduccEEwISDTw9n/qXUS1TcSSVwCVv
	 7w9OmfCOsXB7gO2Oj8bHAaqPcsa2hSn173Jk4Dgp81fVFLIa7aLfngkA6GRjhylVsNGqw
	 EPLXEdKOBBwdBqEtrNsJTBkyehQjC7rdcpEvUq3PFiJBBBIAjUhTQXIKzinkQUx2Zww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=;
	b=BAjclp9BSE4kWD/KETOCLQe6wa9ynJNmuWEFKfGY9jDrs9DMN14CBBCthsx8nIW1n0VO
	 uNOdjl2bg4lHLG035uC17xeqffjqog/dvVLH/a7QMdEgbVAwrgqRaJoljNHH8n9ihod9V
	 rPphnBns3cPGYgP5dIPBHIcLdytNF5t+QAJ05OSWI/3+t8OGgtm+PYIBOxhmJew52cVji
	 i2HcqhSpDvGhjJQQ7C8o76EIxOeRyVg5pRo3TptnBa448kKPQ4g08wCHdYU5ttOcaZDMO
	 nMDeM5FyHavw90UUJ5ZwD6UCUwGKlpXSoJG4XWpcqgSVosj3WhcvABr04ns8OgOSLDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzMfXY8A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgT9Qysk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB07D606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 08:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB07D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzMfXY8A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgT9Qysk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36mviZ2591991
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 08:43:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=; b=RzMfXY8A83xe6r33
	tQP+KmxZhLP7mzIuO+lEpghW4mRPi9vAF4QXxFpHVlqr8zAlHaMnd+BP48o8tUyD
	pp1ybLiHG+j2EC6gYqkwJ0p6QoGXqo2AMrwdtciEOg2epFLVX3qQjD+AisTrNizv
	6Z8sdZdwVNmnWu49CHOqHb+b8RBkj6cK7+ZkyRoBUo6L2p7jgB+SylUAK1jcng4x
	0dt2uKXFP95VE9TVu+9ufF7/nmYZNsYKHDi+C91kYqPi+M33Z2VAfN2hwa4BNCF8
	QtQURiIuG5GMs/f0S5sBfuyF0FE6EwZCY3yCP2TS6lGKkX9mashIvIHF7G0XV7Zi
	SX2RUA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g40f4m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:43:29 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b597143a81so4601612c88.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 00:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796287408; x=1796892208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=;
        b=dgT9Qyskrcq/hUF86SBz34XdRCj4HkwqxzqMBPXdn4xpEdAeFf17dGpQzaqRmhxXHN
         KiVoSivZjDvrZDn3UlX16fXg5f8vmc40Awve+l/9CesYYqeyzr5VWnyMFnHB1XRs+mCC
         pVW5zob5PiQ0smdcYb4VNMtLnW0LfH5OsmdkO9+Rio9y28diLnijC/lMkNhOhCNJzw5I
         +0yLEPx7923MfvVdwPZjxlw/iybtjoIbN+ZeEDkxbEvRMhV0xtkOfmTgMyXYzL8UmAj9
         olTbH0X46pahuUkbVDLrKe6FBQnwFL3eSC4OMC7wCCFdLh1DM+nFYSQVRz85mhaeuhGP
         E8uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287408; x=1796892208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ormvdBaFroZ7iobjF053Xl6oVWCIm4Sy6av+p/M6RxU=;
        b=WfhCSSQLvQxiXWyEipQXzLMIAvMT6cOdSUF7xr+2lLKAI2CeiaRkEYwvufG3XAJFCo
         uVMztb/2Qij6CtaykJHJ9pjZFVtzmJJHBoI9SWnBn6tmj1J+hUIAyn+TIBd2HtzrUAvt
         +bmqkWRvptNGfVxhGQ5JtKzVoPuC5XDWsxsGf+O273GIgN939iqaUQNgLxwngAtMHL3j
         UVfPvMhqw0j1n1DaiMsXO8B0uUzAWMyzfEwC5mQk3XecZl4erznBOIRQENt0IViaok0C
         b9MUzd03eHIlYAsP3VP3iRrJoPnqcIKQJlbU0toeS4flbuCEtWBmqTZ8ZUI65fuZoszj
         mQpw==
X-Forwarded-Encrypted: i=1; AL+hErHQSUJf0qRdpBGsQ/57rJsOHIbBVB6It3Vbwf5rNXLaak5xWexoCl/d6tkAU3/a7LpmFcjfHOD1uFPywgSU@vger.kernel.org
X-Gm-Message-State: APuU4Z+LUw1UPZypx4ORu2eiSxu5+8DOTf8KGH5XCVWdqPuM935e2YGT
	8XcEEVozDIszndngx0KHxF4L2rpNQhtZSaHt41ESUSCK7ikxLSg6OFM/hIbAwlDT7g6HaVs7+/8
	k5qxr+2W2Fdp74ktNl7GLg2/A1lGavxbKUIMHg45bKUw3F2qhx84yJGb2WVWGsju4zI+i
X-Gm-Gg: AZFdTZdBbVIno/DPsvXEHPmtUwWX2K+Cu+DSfkSMmrwNS+UeXXGf4IvZ1PHEw8wnHEf
	rRWVW18+X8Z3+slLwUonUS43JL9D7xx6zPZGxsecZtpfg68NLq//E2ipXg6bwX7/UXdsuwqYNP9
	px8RTxi+FFayot2fkQIGgXW3G8tb2wp96JE/nzEuAO4nIRI4j+YrQr9P/5c9yNaUScbnFYgiP9g
	jabd20aP8rqNjEpYh4cJURimQf8rtZMjzuG7Q835sXGo0LuhwH3VSofvwpE7TT27CVw03h/2FuS
	JceuKV+PWKpVgs4daNlmzrMyiQHT/0M7vgcmIXnB8hjiK3jYPz1GjiCDp6kwXATLJ+VCIKmOlve
	JLVK83NW3nWS+14KsnGH/fxayusxTQmN8CahJ/mQZoDELjgrh4tf2C85It3xJEZSNMjN7O8SuPs
	F9WQ+lOw==
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr40645046c88.11.1796287408408;
        Thu, 03 Dec 2026 00:43:28 -0800 (PST)
X-Received: by 2002:a05:701a:8148:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b55689eac0mr40645020c88.11.1796287407876;
        Thu, 03 Dec 2026 00:43:27 -0800 (PST)
Received: from [192.168.0.172] ([183.83.136.190])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm98647414c88.1.2026.12.03.00.43.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:43:27 -0800 (PST)
Message-ID: <e2c3e93d-0e07-47ed-be0f-d1f932c7be3e@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:13:21 +0530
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
Subject: Re: [PATCH v11 5/5] media: iris: Add BUF_ROIMB_DELTAQP metadata
 buffer for ROI delta QP
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-enc_roi_enable-v11-0-c00b95ea1b81@oss.qualcomm.com>
 <20261120-enc_roi_enable-v11-5-c00b95ea1b81@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-enc_roi_enable-v11-5-c00b95ea1b81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b112bb1 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=fjV5My6G2CU5Xc20peYewQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=d8zwdT0a04e4utu9XCoA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX5YTe8dwwRwUe
 fkEr7rksl9jVzYP2oqn5TS/Ohqz3dnpOn1eSvod5/prlFafn2TteKbcw82s35w9SNlLlgCARld3
 4aNPdaWZrKxy++opjweetau/268nlkhpIkropL8j7ToiScvRw1NV+yK5sPi08m5MNgRaxEjJDoV
 dQ7/0mSQ75BVYj43PKZFr/XrrpEHx8khzkAMtHqf4Ighg9r3W+M27CLkYx/XJNkhqJSvaoa/gwA
 9fbDTIzf7att3MJlpc8VJgUCgFxSaOn2Mhtis8BJe5pqC1p8WUmMWQZHY9Zv/dtgU6+ifTFmLus
 X+YiFceC67hdKtmbZhlo8SK3Jj76Sj1oWJlktjq1MDGbHYtveBxYhU22md6tuBaHFiI433LeivP
 TNSbMSEKZqWij6OhipuS3pw9XiVA084cq6x/Y8e/xzXGqltHmnFEX8hbkfog5IO8QrdR5zodJec
 e5aaMdJxsugEQs6l9Vg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfXzUpI6hc9VxD+
 H1l634nICWqZWat0+4wdLvj4gNK84H0+LQotirp54DM8pnrYL49BACeHcyBhQRcMeLqnvocl5k+
 6Vhe/WaFkiE40Kg2PT8RHXDrE6itJXI=
X-Proofpoint-GUID: 8m_eYnEKpzlSowRh8luNKv5IehOUiUX8
X-Proofpoint-ORIG-GUID: 8m_eYnEKpzlSowRh8luNKv5IehOUiUX8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030034


On 11/21/2026 5:15 AM, Deepa Guthyappa Madivalara wrote:
> - Introduce BUF_ROIMB_DELTAQP as a new internal buffer type to carry
>    per-macroblock ROI delta QP data to the firmware. This buffer is
>    allocated on demand when the application sets ROI parameters via
>    V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP, and is queued alongside each
>    raw input buffer as an HFI_BUFFER_METADATA packet on HFI_PORT_RAW.
> 
> - The metadata buffer layout follows the firmware-defined metabuf_header
>    and metapayload_header structures. The s8 per-MB delta QP values
>    supplied by userspace are widened to s16 as required by the firmware.
> 
> Reviewed-by: Vishnu Reddy<busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Deepa Guthyappa Madivalara<deepa.madivalara@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_buffer.c     | 114 +++++++++++++++++++++
>   drivers/media/platform/qcom/iris/iris_buffer.h     |   4 +
>   drivers/media/platform/qcom/iris/iris_ctrls.c      |  28 +++++
>   drivers/media/platform/qcom/iris/iris_ctrls.h      |   1 +
>   drivers/media/platform/qcom/iris/iris_hfi_gen2.c   |   1 +
>   .../platform/qcom/iris/iris_hfi_gen2_command.c     |  24 +++++
>   .../platform/qcom/iris/iris_hfi_gen2_response.c    |   2 +
>   drivers/media/platform/qcom/iris/iris_vidc.c       |   2 +
>   8 files changed, 176 insertions(+)

Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
