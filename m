Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287355;
	b=FyWw6ZKOdFWBp462gUJpvEniNfvF7/SSQbrDC1ds7xwQb9lxeGN5/h5ZZq05FAJttlc6
	 ytv3yM7JrSXk3zZulQj/vtcpZRagq+87cayrvz2vqr+kf225K9PI64QEf6RRgO9Iee3cE
	 wwbA2+Vsbi59BG6drCxN2HI2VXAM9A72tWWZzXZJNv4JGGGU/qirmWsAkwc1my9Q1MHRi
	 5l8WLdfWtpSngsAW2A3Vrf3IvmE4hAw1u8plBpgGcbkNNjC2wWjNRyI5KPyDV9e0HMeVs
	 9cskIoqE2+w7wsprIPA9tNokY+LPIWhemE7YWnYiGOhkyo/TLt3U69i7MxdByEI3Cng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=;
	b=FiNxHtuj22IC80d+thdEB9OLIhuR76Z9+xoHY8nQXcwylCjqU5gonUDIg5LE3uZKLxTk
	 34wDZ7jvhdNF8Dwl59t3cVNmcKYGrShNZemZLDFgbJZjQXWwOiDJ/YrfL8kLlY0xxnAxr
	 mkJBmJXDwv0USOeXZKKnTFv0ZU/ebDDg1fwvKhQ07zlaRCn8RFdbxzNNaN1ftr0o3ALhg
	 gF5kxrezpO8YaD+e6SoTCdHdQY5uC4Sp5XBE2RdSW0db/UxKI7LrzrAIf0IaLYipAUUJH
	 zhQBzJ1uhYRwf8L32H9hGVYyMXbfD18Sq3CHI2Ld9DjxXo8lrHsQf/8xqkqZywM742A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Menaqs6p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ONhklz/2";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE736606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 08:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE736606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Menaqs6p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ONhklz/2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jx1l2837704
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 08:42:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=; b=Menaqs6pSIe/u3o5
	YZq9sZCLKsxw4HXgTdVZ4M8B3PjYw4sX9ymwQWUX/IHEpYi4fRVgbtq/brbJN3sk
	PCR7iUnwPBNbjHeBbSpd2R0cRl3cBwa4W3eWixjq1ZY0HDiH/S4wKxvFwYC7+bBu
	FdEwpfFYy2ofqsfotq2KsNtPgDJWORh563Qt3GiFzjVKyl1TEhvaY5psqeIxAKZ/
	1jPlAdSZJaRO76iImqsdy0yC7mDJQyJII1qFYAd0WY5l7s6nqrk/e2pLIwDhwj67
	mPNbQXLtRNr+KEhey4JYZBcBGrzxTmeozZA+w7tYGd3PQeGAFevE9KW5WFW06Q5H
	KSCGTw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78usw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:42:33 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so16003401eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796287353; x=1796892153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=;
        b=ONhklz/2RVBeLZ9HX3UOLdFE/OE7qRVixv9AE7aQJPP0vA5kMtlf+Ihfiy6Tg5szsH
         qxoztPhtAMJ/TRPOlc7oac4SSBRMjAzn6Dw47IWqMp0GD42ILad0kzmZmGMOCo31oChZ
         qekk2gB7/GjtWVWF1el9j19R4O/gylYc8jUrlN2qWqNi4Oa3X4bEtqJz1t95mjksdC6K
         kokisqi+tWx3QvPRNY2HYh/t59pZ40GWXUVbdZXuqLbcxrArImGCcunZVOKtNvEWxWD1
         Skt+i1lvw2CLRM1XaqtrX6OzKMcx3TTwEVqiSyqk2nWtnu1gayQ4J4m8WUXlkstwDAYl
         7e6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287353; x=1796892153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZwJVH96P0VYHczrS0GGvIZUGqUynk70pnlLreGeAlY=;
        b=GZOlnje3iWCqm8w426CS0QvqVSHdric8BIi2RLZK41K3ftaP34TVUJmRPC+EuNHkwO
         KxUhie9kcbc8RVyJiaVoBH2ATZHwgK0FbfPU52iiFdcj80XqALqH/xQXK5alfW9UlSIp
         w9hJ/Ef6j31SozATxAaKrkhko/tR2A8OxJtUCdk+Dd20tCGCPSHC6VbtinzYvm9skXX/
         V1VkL0MC35yHg7pN82e4t5AjqjL66VlyuMRy5LmlOor5gXzpQMy/sea2EcnubvSsRop1
         wSe6BKas9xUQnfKYiDvPpz+v/RRhW3wj0PhapT15kKpuw8W1vseROKxzVeHmklavwApU
         t+sw==
X-Forwarded-Encrypted: i=1; AL+hErFUAjnTJxUeN2q4n24G/nH3VIXYSt8JEktlA884iSjAwBXqUKfIqnTwYgQbnRX9R9MOJSl46YezOs61XeRI@vger.kernel.org
X-Gm-Message-State: APuU4Z9Lvfplww7qBOFkmUWCuxtn29/i/UqBmcmLoiXt+VRJkEBaQRW2
	3SuHZodLN9vJw1E1F4oOqoP7vZnrQmgFEmBiu7mlr2l+dLUyOWC1AA3v7btVlX9dlHxVISKh/Ei
	GHIFnW+web3+WjKBXLmLbB9+2aQiOuOs7SpCJqpF7BAvn6dgGeVOxucGQcMQ2rgCERu6f
X-Gm-Gg: AZFdTZd/9ypf8B5ym1qZDK6G9d+Fbe4OMGSrsgZ+KkfF00CsU1UtY/Q7CUP4xyFKwK5
	9AOfAjOMbRYSaBb0u15I/5XyjdfcQ9ZU8qSjy8IEYaZQHiznHpi2aeHrfEg9RmBYJ6Td73j3z6N
	dJiMfS6fP9yOWDZslZvx64u/YM98+Rt2e/tW3s5j0/Ij5vEFT+zNsbq7zEQBbzx1d9nthmXA3oI
	QbLnLoSiO99fsvlu1xNuMOVa2D79+5Li1D7s1kHAY2jV8oYkJY4JHOWWWjflcwkCM7AL0htfM2t
	ownp1LjrrY9sUN7p3VOtPAHvkY6rvqxbuKXR4z4Pz1SI1f6Eivof/iUH7BA1UrutuPuU7VdoWBV
	0VK76GlmWYOW563ynvEF6F7cu9ej5tM+Wws9VZ8fkdjgXN7SwcfbfabkL7gtiWyvyHTzAzf6ICo
	Lvtf7b5Q==
X-Received: by 2002:a05:7300:10e:b0:386:cd61:23b2 with SMTP id 5a478bee46e88-386cd6124c8mr27532194eec.40.1796287352621;
        Thu, 03 Dec 2026 00:42:32 -0800 (PST)
X-Received: by 2002:a05:7300:10e:b0:386:cd61:23b2 with SMTP id 5a478bee46e88-386cd6124c8mr27532178eec.40.1796287352093;
        Thu, 03 Dec 2026 00:42:32 -0800 (PST)
Received: from [192.168.0.172] ([183.83.136.190])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38747a7067asm3673807eec.12.2026.12.03.00.42.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:42:31 -0800 (PST)
Message-ID: <9964cc3c-d12a-45df-8693-5614bc8578a9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:12:25 +0530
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
Subject: Re: [PATCH v11 3/5] media: iris: Add ROI delta QP control support for
 HFI Gen2 encoders
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-enc_roi_enable-v11-0-c00b95ea1b81@oss.qualcomm.com>
 <20261120-enc_roi_enable-v11-3-c00b95ea1b81@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-enc_roi_enable-v11-3-c00b95ea1b81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX/9O3PXbP9IR5
 5bOrs2bvS2gEy4dw0XyAbeqhJMGpWGqUkkNQak4Vrk7CMLuMD6KcWJm5cZCFm7nO8ud5gvGdF0s
 1J9URM733pHTQQg9EMC4iD2YGP8u6Ib+jSbcUNl4uPSR1V1ZVLkc+hBk/1vtdi1C1Fvqi9SOP71
 nKbI96N4sOSgo8vRUTpHi+XRvKgdTL35C/t7YyP0dpkI3by83F0I2pCOWKF03JNloxSXC9bH7EN
 rnJSH07fCnrHP1gDt82QJ2e1qi6TyyyCEz/mGeIfA7mM+f2+1oxkzs89EXCGcYv+yeyRKayBCjF
 r9eaROVj09PM5jsZWknbIuCjEivQ1KDkvYNVDL1vP0g2Zaa/URqtxp2NDQ7+qmZcWa2hoZ+QfwT
 K70DgtHc5BSgTtJMLY704axlGkR622lwBqpCLuy+xbsr/Hd0Ec0g6Xf0MoudlMi0fCXzHsC00Hv
 5G5scFCg/XVDA8p743g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX6tMgisK6Fh2X
 BL2t3yhW1EGQ//BnuBY5yqWue6XRx6CDtFQ1+i0KWUndS330iMUkXlyfS60Yt0UkMhbGItg4jJd
 WPsrP2EoFibakydhAhTug2oVtjCpXEk=
X-Proofpoint-ORIG-GUID: pdqgN6gpBXiSNVl3S7K1bNj3sPI6PVMf
X-Proofpoint-GUID: pdqgN6gpBXiSNVl3S7K1bNj3sPI6PVMf
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b112b79 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fjV5My6G2CU5Xc20peYewQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Fcvis6eYKNI3zUu7-0UA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030034


On 11/21/2026 5:15 AM, Deepa Guthyappa Madivalara wrote:
> Add ROI support to the Iris encoder driver for HFI Gen2 based targets.
> 
> - Add control infrastructure, ROI_PARAMS and MB_SIZE capability IDs to
>    platform_inst_fw_cap_type. Extend struct platform_inst_fw_cap with
>    p_array and elems fields to hold a pointer to the per-frame
>    delta QP array and its element count, set during s_ctrl.
> - Register V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP as a dynamic S8
>    array control (max dims = 139264 entries, supporting resolution of
>    8192x4352 at 16x16 MB granularity).
>    Register V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE as a read-only U8
>    control; g_volatile_ctrl returns 32 for HEVC and 16 for H.264.
> - Define HFI_PROP_ROI_INFO and hook ROI_PARAMS to iris_set_roi_params().
> 
> Reviewed-by: Vishnu Reddy<busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Deepa Guthyappa Madivalara<deepa.madivalara@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_ctrls.c      | 70 +++++++++++++++++++++-
>   drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 13 ++++
>   .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  1 +
>   .../platform/qcom/iris/iris_platform_common.h      |  5 ++
>   4 files changed, 88 insertions(+), 1 deletion(-)

Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>

