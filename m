Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648188;
	b=gpByeNYuJSwIXNwOuSBcO819+lVOqkHRqBJsspwfYm+GHLbnIAv5BW5NCVFbEo8iF71x
	 Xz70hcD4ecJB3rnJkBVtHrSc4WIXoTdEO+GLc7HclCz11aMtaipvI8+EFxftjBsMTUEpN
	 eIxua8eXad5RexUGb433jHps+uYXFvHJJfJwoeFUD+aduRkt7O4nxmJvRj7SByyGyrVEe
	 2iIK348iJa4YHkWmZZFbdLzpzsv7NWRZavHqY221hpQBrnHl2ygUQAI8kE4p02O6UHCZ0
	 aJ7WySRsSnVPXINRlbeH3QP7IzS4NcLDIrNrrWlFQtON6QLlbiTz9c8ukxN0PPwkFfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=;
	b=NqFMTohIVbwJVpwAepBv4UtZtAuv5bFfgxj0nE/9eM9q2N9wP7VTEzHPMVCOzuMJep5g
	 rsvOE6zUYTDRtkUq5wLn22Juc0Tofv7mPIYr2zSmmvc/mYfevG4vTxI74Y4NUde3n5lFe
	 IEe6PLlJK4+pzUr3uzc29nBSGZY5BX/Od9UmqTfNByGI06hTqktueE7SR7mDrGSDAe/+O
	 CYYzCTyzIuLVPOiXhTAp8o0HuRnrgoKfYXGWo6WBICi/OmtGJ0cGRN32b3D5Q5XbJo8KR
	 dN2UnsIQ3oF+FZbeuHkAk8P9vM9zYICmhH/gLw0A1KFmkT79SAILX76dbXc8OwfZwDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfAiU7C2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ciUqiuJ2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A94606A337
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A94606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfAiU7C2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ciUqiuJ2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ9A94162282
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:56:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=; b=YfAiU7C2t7iDeaPq
	dSaZK3up+5VYc8Tr4UbtMiapcMp6bz+vmQOXbPud+VJmwYLxEbC6wrR9uVS8knIS
	HmL3Ctf9AIIvsyXSSD9hJXBH1WBMuflwgNrq6XObdbORSUZ36WNiAI+1Qtyc9rGI
	97Y5AOeit+SFcuSbz3d2jgEzsCCsOJ7ZuZayIzWK6nsM0xB1WHyqLQnntbw54OUl
	5JElm3fw9FwULnPAMBKmZ+/kvFSUBsukNuvbxu/NkSz2a+3nfct8zItVuF8LbmKM
	rz1ZwlqCbghzwDVX8gCtwisUvd9RTURHYbcd8riC5VBFrWCj96JZfPQppDNI5Z8u
	Es6L7A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0q7d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:56:26 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so5391141cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648185; x=1797252985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=;
        b=ciUqiuJ24fn1M1viUgN1rnGZueb39/GeE/H4oFN85Ycz6KLqxIFumW+/Fsqwm5IVEO
         82Zkrq0WrKMvNXmTQhs1jpiZnmYDH7/ozBwvKz0Mpm+i70BA8rH+tJ6tf9xVvZ5aQ6z5
         tL09K8mJ4rz0p4bqNBJnZxzn8Xp3n4PbeeahAP6zHnj1Oal286tfhFRoabM80AXItT+w
         C9q2XsTGLvGeSlOfUfRErGCV6rL1Ky4nD14K/z0chesQk8+YHjUj/omK0fOzWkdHHDjh
         UiaC2zf+IdkfU14PqGLMGe8MQimh3Y3xi/WBIXqQ42fSNdvhBo1w+tXIOdmaBpdXWLAb
         0o4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648185; x=1797252985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZYZOHXHU08ShvNC+TnbUM2QU+kAQQCSnyrchL6QMXY=;
        b=pvz+KI8pyp/9aSKYNS2uza4jeqQ4mkxabR8VjRgNb3+DE11GKzaouYnB/s33L9ojpY
         JZRH3pp1B/0cFdOxRA5/6XamX8jaJ8+BjV1dw2+nUm8yTDk5r8V7Xp3t/uwMQW8nC97e
         FD1KYBUm0Ner9CtVnvokfKuAn+Npi2+7+1dRWsBFnXoko89B7rZKLL9Q1LQaC9dEVOke
         wTqyZ+LvLbzBpKUEf0G2Xb0rGwUm1UJJ/D8QzGQitNs2aStnBhg0AEQv6QYIBpUFrbOQ
         yVbr7DIZSt6bkqEgb1DSPiRUAbiojzaAsqJIqSIGoJlLIVwleJmZ1wALZNCipgFSE4BM
         /MkQ==
X-Gm-Message-State: APuU4Z8cYPIUUgv2VzOoqKqwuotrXcbkusqN35AR3Z7vilNg7ABVdAy4
	d6mvPV3iFNNbvSYRUXNS0p/Rm2wqESCcQjjCCrhrsdQ+kmySVHK07gaAzHF52t5xtRBLD31eXHQ
	jCYiV9Yx7yoPnsNEOWxw4r5EAUQz5bsU7rx0Y0ZqSzTW6xKfCNchj+j4JV1ZVPh6LnZm5
X-Gm-Gg: AZFdTZe0Hp/7w5KNI+rgx2H7CKh5vXfWjAhlS2rACkJo6c84ZyrPWnGoezLH8rfAJ3A
	sIrtbCJfHCeK5OxZMVtbXaWYDyQjqp47SlJPxVAdVtWbNDea3htVu1Ak7YhA//tLshvQ8zUuJ2w
	1lB8d+VZ9D6j8kfM/fOnbsjNms63F+mbjzSj/OOp695Ptgjwpi5cVPKDBPi4LuXj/jMPJGEqs7G
	xfLZpENzXypRfawWVEWkN0xosNpS2uphR5kOexEznCLnx181ZK0V+Vg2axSlUXNyBexP1d7l1Ad
	1G/l2KJnC8FqhuubavgyEP7NELkouGvLGZ+FDQxuDnixeMB3HGEQOx/1mtcUUyyj2/+vr0dAy6k
	AVha7qQg2p3uiPm2ozTK5QsHU6Gqsdls2dvThp5DFli0ATbtXY0aYVYmguUuNvllOV7Y+0w==
X-Received: by 2002:ac8:6145:0:10b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e464990f6mr121311661cf.4.1796648185275;
        Mon, 07 Dec 2026 04:56:25 -0800 (PST)
X-Received: by 2002:ac8:6145:0:10b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e464990f6mr121310961cf.4.1796648184609;
        Mon, 07 Dec 2026 04:56:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b9296sm422927366b.9.2026.12.07.04.56.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:56:23 -0800 (PST)
Message-ID: <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:56:21 +0100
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
Subject: Re: [PATCH] drm/msm/dp: Skip IRQ_HPD handling when PHY is off
To: naidu nama <naidu.nama@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_riteshk@quicinc.com, quic_vproddut@quicinc.com,
        quic_mkuntuma@quicinc.com, mahadevan.p@oss.qualcomm.com,
        saurabh.anand@oss.qualcomm.com, yongxing.mou@oss.qualcomm.com
References: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX9fbYq1xRabxI
 qSGq/5X0HGXDxM6Hm3z7xEETNTUhhPYF6JOAxP4syYWYWgLd5XWU1/UT9oNL6auF7bqlvhOlHGt
 SZniypPo+O8252kLaD0RLwXzQaPqXiE=
X-Proofpoint-GUID: 4X1lv46DYzqxOSkrlo3m1BP5Rnr8w34L
X-Proofpoint-ORIG-GUID: 4X1lv46DYzqxOSkrlo3m1BP5Rnr8w34L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX4O5P/8W/V7PB
 cUPicDBjXAjjR0Fl8u3sCOrLaLda5b+ZqdjFkZnPZaWT67CJ30xXOvc3/2p6eK45uBAj4T/zjWc
 sB9aKZOYKDOWwGCJJi2AKv1wAMllWG2uxjuR1Y/oW27xdVZGNh0AYmZspDXXEUq46OfykAEgenY
 B/045Qwrpnk9E49CGELkXL78vppP5JveaxarmyC2ZPThitBRT+VFC1qacIVxxwOfgvgUcQSJKjH
 Yl9oyEf45dY9ma7MITUUmHLOdUe0uHDt5GLIETeIpD0fxK6sNesZMa+FOMimS1im3IhF/NAdmEA
 RmQcAN8bfz62bZjzVMu15JuW5xPPJxqwhDRubRE3P4U3MlqxrXASVu3BZss7XhD+dUHdjRfy1kH
 HrR61AdtJOfx+QhX/vh0r5OLQcPmPbc0x3LeBu9q4jbjZO69LkV4Sbby96VsPmDK5WztOKIyBGe
 6cH6zG6KIkTzqC4GXmA==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16acfa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=aZkOd-TwYzpFp2WAMfEA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070041

On 11/27/26 8:20 AM, naidu nama wrote:
> When DP is plugged, IRQ_HPD is delivered when PHY is in uninitialized
> state, In this case avoid runtime-resuming the controller and
> attempting AUX access for an already-plugged, while the
> PHY is uninitialized state.

I'm having trouble parsing this. I think I understand what you
mean, but I think the message can use some more clarity.

Also, sashiko has a number of concerns

https://sashiko.dev/#/patchset/20261127072055.2144407-1-naidu.nama@oss.qualcomm.com

Konrad
