Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419003;
	b=TXMpqTTJ4tZzcLhVMcpgIS9ec+7/mulQcHmpzxF8OC3AeOjcQ9YHpAvfHAqDXBFptYpX
	 JTajLHWdA10f6Xxb8ZW/VtxLYVHfDYLZuNqiR4nj5naIazsByUH6l3CTZVcrNCAkdTlC7
	 3XrZF7OzsLkyn6eAK+5ga1hEvazyanHbIWyCAlW9FvN8dLFvXwDiE9MHux4SmROTdXCp4
	 DJlguaIinAqv7IJWzEBUnWA7W2i4upHzfostxQQDRhZbKstZ/EYPr34QUjdM+Anb/INtD
	 g+f1C4pkzhabMUIBfJmcj6pJs+nTh8RgQ5H9/Us/GXhBoY7vKk66VRkj3trWVLTjjIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BDzM3t+qV8bGZ1U80A0nZ6nOnCPhRmjI0hiJ/7cf4mk=;
	b=hBgTTYo1SDWJ9uRZfdu8859X2MOp4DcgoNyji0k5U0gnrftXz34f3ZbqVrUIHaci8e8B
	 BGdXJ+b8srKtpCPaaw/5mQ1TwNQXGsjZB4xDkofqwmf6DpM74s9QXZxvBP2sjyhbVT2Cw
	 EabXLBACMTJyp6lGNXKIqS4tZFvJaXaYjfLRC1G8FK5rCXyR4p6SHXfnroczCV7g0MIOb
	 jesXhX6AGgdw0L/O13XWAhFIRsin58/gUQO/Do24W2ezOMdgwgWK5uW8zOC1B9wTeZRZS
	 588iv9eroNEPenfdR5+JeO+SeDgp7ZkKQGJbSGAS2ZgHKLljfDKTKjSBUzgzCVvu+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cw/NMrQG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2cLLt7E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E476606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E476606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cw/NMrQG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2cLLt7E
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB01gt019682
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:03:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BDzM3t+qV8bGZ1U80A0nZ6nOnCPhRmjI0hiJ/7cf4mk=; b=cw/NMrQGiq5ytxER
	mQpfnzmeaMqLlmBS6bIm8/ZXqYZb4O3nZ6VOpX/aZ+zXHk4CTIBsvU8WISZ4N6Zc
	4nxMLUvP5DUWaVrgwXI7xlRO1d/GF0Uzs42VX0EZzcKHCBj6YZ2NAFOxyy5L7No2
	9LvWTJADoGZ0RbOM2zcXWDVtnkU4q2/MzkSfOMcXOhNcxu3f4Tm42cne4wafVOpb
	hwnvkaUs9FdXPsnwqYeV84kE7KbM6aNIrdJ8OmatOUrfRXcjoy9ui2uTtX97uMOE
	yDjlVEpqkUCHrm6dbSx8ayet6riuJknaKQ5+GFu3DofyWlqkuCnAPrm8fy5IGYZu
	UXSHAw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr0q5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:03:22 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a17ec1fadeso10867241.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419001; x=1798023801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDzM3t+qV8bGZ1U80A0nZ6nOnCPhRmjI0hiJ/7cf4mk=;
        b=W2cLLt7EGLQCQbZBAu2f5sPfgB7uJsm4YP3RbLOcAXCzPpRPiVPs2ALar6UtDjRRxW
         7t2CBdYKsVbdE2W5HwokG1oJyDBuxPvydCZsOR2xPnsKv8nTt6z8zq0LBY8F61HyVP4J
         mT2x3waqJodvkUR5U3ZLr0YVKq16oiZ4TSEQqb0ExCppSRFiGUDtmD3YZxc0Eww4g6/c
         7b44HQpT/amdcrm/RJirz58O2qV5y+laSleZMXdpzy1LF4suBo6AHhDkAK1zuJYUAkto
         AoAIY2RNrNdzB68m8n3dTqAMzNiDLQeIESrdvWpYwgDwnoSTNO44cARvyeDLGVLtk2ix
         foag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419001; x=1798023801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BDzM3t+qV8bGZ1U80A0nZ6nOnCPhRmjI0hiJ/7cf4mk=;
        b=G6ZtylFOjpuOj4YoPBrxrhxSYF3ybOQhJ6HAGOAgjYNPQNRiYKLqQSlMq9Nuysy9Cq
         YGYAaoYSZRBRaxriyswlFtvWerMTjnhvetRHx1D1v+8dy769IOav2E5LvdBQ1GyfIfUj
         +FSnNUyURsS+QpGZxcAPznOQb5Tc4fCLBih08IapetwyoWYX2AmIFP3eOvq8OObijSLd
         A3wPS9eWLJ51CgUsgEuHlCQ4QakIrUPXWGnUdfX8cVTmzfqecXySNeSapGfAY+49RRGn
         a5H/NpHE9ODqSW7SiEUkztDbLdhv0B+FHfur/OnlPeGkZNYtjts8nA18N6iUot0qdujC
         52Sg==
X-Forwarded-Encrypted: i=1; AL+hErGmKup3n+pO9+Ee53n0tbtshHW8jibepGVGNb6tzQ3BIgapLYowtRqiDYmoee98YRu1Fuaqf5pw5IwCeNrF@vger.kernel.org
X-Gm-Message-State: AB4q+uF7x7I4kf+02IAQEJ5JU/rg7R9Lwk3y3R+fpgE2qZA1YbdBGJlY
	eJt+vbQ61ugJXMVP6gwy/W4YYx1OZcmFlLxJpkp4N0flQdLPA+2T4WIVmRDxO6x7gfZniJxmUIQ
	DAhkchofk0PNLpbkxcqZv0zJ2F9hd/wm6/y5QPCaaDEibLJvBTglBT5MiM0v9LhnAcYlU
X-Gm-Gg: AZFdTZfWVlli2Lu8eBXqjbS+t+xGYFsk2tOqtuCofwy28eLmsvE9C5dwQI39z8ldDs0
	fWguCbBE01hqYVxzIOGtpkT5FrYrT061q0TS4wUZMy3eiZkc11sP314QInLHieJFKdM05/8/R1f
	30j5ba8D6XloAgGjncjoC28js6GVUbdPJ0+7ftE5a0KZY+YpzvbDCtDxR940K63DP1Sjt74qm7Z
	zEAhsr1Tft3eh2wBtskJTcUXkTjsJ319KnHSjjjrNdcM3OJYJnddKWM6M0CRX/qFY8PX/OS7hgb
	wO74Vv2VZWTbScu9PeMjv/TnLBXOKoMi+2YL3x/6Gvy9usfdPOqhwY+mYn94NwJr3LmOb8iKSwc
	jSgGlL/l873f/JhhgGyhMkWk8RHTXtcajaDhjN98GNX2m8PRKwZOkOflqUkT1GNwHNBoQUtSjtL
	2B2S8ulA==
X-Received: by 2002:a05:6122:3408:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1ab2f7016mr1777548e0c.0.1797419001356;
        Wed, 16 Dec 2026 03:03:21 -0800 (PST)
X-Received: by 2002:a05:6122:3408:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1ab2f7016mr1777527e0c.0.1797419000899;
        Wed, 16 Dec 2026 03:03:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefa4sm68165466b.53.2026.12.16.03.03.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:03:20 -0800 (PST)
Message-ID: <8dde1f28-e4c0-4c96-9539-299eaa4faa26@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:03:18 +0100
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_mss: Release the QMP handle on
 probe failure
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org
Cc: sibi.sankar@oss.qualcomm.com, swboyd@chromium.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b226ffa cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=EsNEGHMwxWEYKi4iS0gA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=o1xkdb1NAhiiM49bd1HK:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: Km9PfMzrne4KaUc07HPWoHJBW_SVs0jZ
X-Proofpoint-ORIG-GUID: Km9PfMzrne4KaUc07HPWoHJBW_SVs0jZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX8uHseDOi18EZ
 YzUleGNeRTs0J7CXMbI9CCpGdIEq9Ubb2lT7TRyAwzlASMxq3Yqy0IxKm1AKAcrPnGkSONgepdM
 +O4kdzYrWn8ynXYdda/1+kFSvn3lZO7e/go4okAjubcLCke0W1VYrhEaNntW7PWzrTsPTpGoqFw
 +BQbe/2ch4utFcZ6nkojBjM5tFqJmZNdjhNK22Aphfmvt789c8dLHqKE+oh8btJdFyo7llFuCNl
 W7YNLZ/uXBgYMyndxErvRJ/0ZSO9P5FigcIt4sS+p0aAylq9HrylHIcq5eLHykFVkVBmvFfOK7r
 DTRimBojKayQKfs8q5Eks0t9nn5HImHMNxDjy+A7wG1o8MQMObKlmAS5RGJPQIaHDqzJWrqRyVk
 JYXof39Hnakx7YZleq7zD1JgCvgJYw7jEQgVnNu9K4VJ0/q/at77FlLoqj3lCya6PViF8MeM5qP
 BzLGZoEvK7Ra2QAHewQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfXxtPcwwalDTf1
 vKdNDGD8PArSW40/4GA8fiO8Gkg22PKIUI0fArgdx75o6zDu8+RJJHiXSKpjRFjVUp8cSb3C3qw
 T9y5lfeVmWX4I6hKW7gerCFi1kTilUw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

On 12/11/26 6:28 AM, Gopikrishna Garmidi wrote:
> q6v5_probe() calls qcom_q6v5_init(), which takes a reference on the AOSS
> QMP device with qmp_get(). The reference is dropped by
> qcom_q6v5_deinit(), which only q6v5_remove() calls. If the sysmon
> registration or rproc_add() fails later in probe, the error path removes
> the subdevices but never calls qcom_q6v5_deinit(), so the QMP reference
> leaks.
> 
> Call qcom_q6v5_deinit() in the error path, after the subdevices are
> removed. The earlier qcom_q6v5_init() failure jumps past it, as init
> doesn't hold the reference when it fails.

Sashiko disagrees

https://sashiko.dev/#/patchset/20261211052810.4075264-1-gopikrishna.garmidi%40oss.qualcomm.com

Konrad
