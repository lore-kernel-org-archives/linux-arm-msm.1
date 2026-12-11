Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980003;
	b=GYhDgPRaAB+2kFN1gZyCl4yc48OpgjlPiwwevGf1IHDy+3gzOBtfqdw5pK5JLsqnfqgH
	 oYIlxWm3aoqH9BqQLwzIGAae8ZkOGr/Mb8qGitn4mcdu9JsMPXTcEBfP8vtFkq/1sLIZo
	 2+bAtPvbJEx2FviANeGgAsdK03h5KIsLBvdGq/9+31cigTWxeAcOIPkhaiM0mzBzBJYv4
	 IlYJtLS2InwAJAd9M5TdIo/2swK9o70GlRoW3LBEl1saGX/FrEjIngcG1cQy7W5e0qUxj
	 CbfxIOkB2JUoDOvwjrSDXeJ9FByfZfnaWBAf71JUESfid4pUiJbqEHYEbE+H0n4hRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
	b=aLnXtttX2TY/TkpKvs+T3+1sgekboYPpqLkjHwzFyLLiulrHG0pUYTn/3akvrpYPSq3p
	 3gWWNuRRQo1MkDt+OlxRRKH67PQQo7UMTAdPQTWf+ILCBd2YvPISdlEvbh/tYAK/UrHbr
	 jrHfNJ5dqZqkIwXGdsBpQ60InmLgM9/w1/9ok6R9gNoQOlYZW0KWkBP698t66Tc4R10MR
	 bZeiPo+ZNOEE/hOZFIK/kMjMU7k7itUB5nZbLDdZ7br1dryERBGCZuwoux+mQS7TvxAXo
	 5Shc+r1kp3K0ExVxJ7AAcbipvqOvWONVSvKxZNg6ViIEu9BdomD/10m1F+M5iqdDjzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOQDWwYs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ln34sIRv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD39606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOQDWwYs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ln34sIRv
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYvd3513093
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:06:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=; b=LOQDWwYsv2uZLtf6
	EDjaO/0K+qltzv/NNCH13R2HXxV+zw62cay1BdeDsAKAYGrmBBfUIEHH0Up5rcIP
	RloUun8TF2yZTYMxwQSKOf3aGh3wXAmw6EyPf9j3Ay3J3I09/DByFkEG00dYRX2y
	/EhH4Ve8Ux58ATwWn8c7ccP5gVC5bleynyahwsXRKy244B+3UgWRXPuLRi6arVfA
	Poq5QEPa4Mkg+lbWKBJd51NWarn8R1DvfBrJgdaO6IE1yGf8ovbyjw+suA4Rm9+K
	BGKCzEVEyZ1C/EAtqZEhAgkxL+T9dRgrcGXEoUsg+d9AM2N29BrkXrAlyhpU7F01
	WAAxiw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdajmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:06:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso2072701cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980001; x=1797584801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
        b=Ln34sIRvfnVgu8SH883vYaX/NiQJZ6FbGockBeIE/dqing7DZc9PAVCm3rrP14WhSF
         JswLzO1QAyPfj1cFKS3fDtHwH7WolWhUwL5s/4nGPvx9kDgO1dC9GKog8VTzOEA1l599
         qcJ4ALBT8clpQM/DZ7rBxOI9R+7v1IfEkTJPkW+cEqoVBowxH5cf3JPnQoNGPCMB0G29
         uXoRDsqSik/DbGvaFMmlPBICF8+W/Ouxo1haFN/DZKiTs+XhxweO7c+VqgP/cl2KwX2w
         PeyatFhlIInlu+8jxqWwQSIbtpFs5hdY9KFoEAUSRjETa0nBTqwRVgs2tqDCOnYvfdqY
         mmXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980001; x=1797584801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
        b=RdvfAbyXEDsK91wiBR2mCviXlO+RA+kHlXdzr+RR0XPxcdkuWGx44uyLeNpj012abf
         V9iPezogvT6zu7cFYRbuLUBBbU/cHtQEaEh4Nk/DIuP6A+zDXxe7LtszodtTRGkSoJvn
         rpR/+bpWApjGql2g7eEWTb0N0P/Oz5ZHIbChIxhm+LsL8soZZunuWZpKrcQ8e8QpbkMA
         uA/UzSxJN0+VdSqdE6mfaMAKEU18FsWjTO44syBGsBIPMd4+/lskyEkddQSihKf3IbDa
         97J5twK16z9MnkUQcds6GR10Jg2vGstwdlzIeqVxzi++zUTSAD38rUhN9J5GwQ+FBQv5
         yBLw==
X-Forwarded-Encrypted: i=1; AL+hErEr3d1sm29fA2WV06yaIDiD34SMeU7NYToPB9a0bVJc7AjqqZjmx+pe9vCgk1eDGyxxay3yB+XjYqH5IXd8@vger.kernel.org
X-Gm-Message-State: APuU4Z9tWkgGuZOrLBN5SmmwXtjn2AVroOdQp3EMsVjFaHw3qBk7fqNH
	Ek4INwfLUG9OptqefPUxHax41ufvNMawGd54CXplAab4hy9g4TFcwVX3tt4StVyqmCve0CmKBpL
	BULKajifb0raVBhFm5e6+m4FdGSAJ5TBbieAU/ZSWf8nz/CUDVceKe0xcYEqjnwWpoyD1
X-Gm-Gg: AZFdTZfyOufK+9ble/L8Ydgcw73MFQqx3UbAcdItDN7OfypyCCjv/pY+ZCw/3gO8MD4
	ab38vlpX66ndIGb6NZEiknhURI2G1j9ZRMjE7KyA7WPJqviKrdLSar15rgkl0f0lc9HJprEWYKR
	JRx4oNvgGIqsbuCijs2eSfv6/vblvb4b3t1bywnfv2EhPj2G3o/rAkKA7N/BB5TxAitsLvykkYW
	Fpwtjb35sNbrQKHm+euANSQff3hR7D+yYnxRs+7gZ4/4quH3SLlYjwJDNDhBbdl15hWc9PSu8mH
	UYFXlQW26eOJ6T/ckRUUuoSO+LKT4zL6OqcuBU00kPqMQ/qcynTFilpSPOsTlKG6dtUCkHAdPz3
	9N9bdIssI2Pxc8RfAegMzwnYe2H/6jsGZmZr/2Iom4BXk1bHtpFVGJlisVQkJKII1Zhq+pfg=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6349391cf.1.1796980000844;
        Fri, 11 Dec 2026 01:06:40 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6349091cf.1.1796980000384;
        Fri, 11 Dec 2026 01:06:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656aa2sm60254166b.10.2026.12.11.01.06.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:06:39 -0800 (PST)
Message-ID: <c2f412e8-5700-40a8-8434-ac23bf07d085@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:06:37 +0100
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
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the
 remote before the work runs
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Sebastian Reichel <sre@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129134442.579-1-tvlad744@gmail.com>
 <20261129134442.579-2-tvlad744@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129134442.579-2-tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: FgeP3GCNxYBzpmu06FBVAnVQztXhTVUq
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bbd21 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=PPf8kqn2ulLSSKh5dDIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: FgeP3GCNxYBzpmu06FBVAnVQztXhTVUq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX7aLOSl8O2/1O
 THRFlDspFn/0/xMmdN5eo4uHf9Nt6Py21xp4UHoCScOCFKd7XPs3NPZ/iK1Jctr/VVG+DKiUD+V
 py7tsiZznohq2cOBfzI7mSUlnUMF8DHZdLzkNymEKve/qnve3H/Dj9BGUR+ALxHo8vFpgj5AcEl
 0MnJqdMRIMeVhTTNa8mOQI5N7gYCRnNjiiRGya/0uqx1itTdNJ8ZifBXDjr0bJzV2eqGiTbsc8J
 dEgmcITGVB2jUUUW3w0Yp5RguODAVgurRmCvC95yk4xMG9HuTvnb0T/8BzDYUlXWtyzy7UshAor
 09BJFwo67bRmeMac+7I9XiZS1u1dAYAxY995TzPvID2g/ZxcLoDYO+ReId3g8BjEAinvK8aP8Pj
 SQvvkXJARAdULE4zbaI9fERucjypKfmfs6RJ+oF4VbWjROVqLPZuK7IvMPnq/ITb/dSRg2qadO0
 ewxDfEqk/FYD+jWquaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX9Q6UxcLmyKYO
 VGSAqRusYvJuZiYizWJvPXdPfrzzApctLNU2wrt9xEDoM4JyL4ZdLbWQiB579B202JsjIpqZTCd
 CN3Tca9b88M0/rxeq//qLby76hJfJB4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

On 11/29/26 2:44 PM, Vladyslav Tymoshchuk wrote:
> When the remote service goes down and comes back up before the register
> work runs, the work finds the service running and UCSI registered, and
> does nothing. The restarted firmware is then never initialized, and no
> longer reports connector changes.
> 
> Remember that the service went down, and register UCSI anew.
> 
> Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Sashiko has a number of concerns

Konrad
