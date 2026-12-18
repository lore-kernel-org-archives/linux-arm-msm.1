Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593717;
	b=kLnA6UHb/WPi2Yf3/cHxr2u6Xx8M/YoGg8K1mIpvmemKP1pe+50Ua3r73VfhnCR+sLj+
	 MKlCkkPGghwSbfp1EejVEShm7Ry/JHrJBeTEgvL+6rwmQDtSp09NSOf5WH8iZ3bDj6oa3
	 eTec2RcZo/ZOucO1HSl9VEXy4lZpnZXQJFwFBVL62JatuwdVThPEL2Rk5e94qS0mSl5CJ
	 DlvGmYmnrVReKVLOefRyC1PckoPEe7OkW/7y4e3t/euJQqCj5cZUTgUKfUwmXjvfw762d
	 3tbm5DgcX6zmxLReynuCobPBIH38hM94TA9+ZqU9pe9LVERM2osRNrWzhAjj1NkKLIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=;
	b=eA2QGfGaMFq9yT0L8nAeZe6vJpdWORX7+U30cDO/iHx673x7MsbJ7XShqomq0FDTK0AK
	 Q5JCE8DESpxLqSCRp7vgyCFptp3hLIhtuRZrOuNJNzKFeQIVVNDkBobWlzJ7ivgx/mTdX
	 teohGdwZUZcNwYM+aKCbF8liOAhu2angMmBbcDfqxk4FLML7ufVJ3XS5EQGfphyVq7HWd
	 twPBlUNmF/dqfusVq1u5AvQ5Twutd2QSAUH8XfSPAN8tn6m3Be6fBkcJUkFqWTnXsISBm
	 osm1uTX54YqxdVzajVxlY2OUU9bgKkgzlTkZwE2HIr4cOcCSh9GTubtDa15+zoRJm4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NXQwdydX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvrilbOr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA4D606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA4D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NXQwdydX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvrilbOr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Ptgr2852081
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:35:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=; b=NXQwdydX9zWAPu2M
	XhTXmmAWda81WJ8ypDtQDT+RgCW9nCEMnG3mFKK2Y0wtw1E0F/yG+lsGRrFCRVro
	87yWUC+1865dc2nJvd1CXxlBahuVa6yQMFHDiAvaD0tJ8/xjzcav3C0N2nu8ZO9G
	Zv/veZfNJcCDmdCHQx8LEEtC8aXCe6Z4wXjIchfyOJxm69xg+bSHNvxNKB7kU2l4
	viguEXtjJREfQHTyYoz4pLeBaiIypBG0IQdR2VCPglT0LfFvrDpBcQfyBT2l6sit
	k28r4OsrbNxen041kvOPYKpjiGlBq+IieKeMfw2r6EQAYrUNUfsPwOoKUaSx0jsm
	at1wMA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb97cc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:35:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece5baa1eso4476711cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593715; x=1798198515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=;
        b=VvrilbOrpMtiFWVONluNljH9sKSWDlsl7Phx/VA+tJBC46zHUZ76zi1n+3HAZPlrhL
         55BAfmEaqAjG+b8/EdrTQZQlpoBc9cbyFvOB7nja2dP7WC4zEteDqNE1FuI0Vs8orQ3D
         /L+4EC4VLU6gHV1ybzMl4BuWdmKGMl4XEWmQR/jaGYa8w1mSP9778ZqvrC/zVBjPKuHo
         EW1+EHIDGa6rjpO51g3vuJSB8d0hZBUby0yoeIzH4Ds99ltRQ7lgpyDTl5BMg9dEr64w
         jWEW8B8zRmIcFpruoHtC51FHBWcbLzE+tQa2x3d1UO20ROlmzlx6sYAx1Q9yYFllNJ7/
         dDwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593715; x=1798198515;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akRQduNzIB/Q3z0wUFqxc9x3sYgdzPBInidjuf2hjrc=;
        b=doOVLMIuMglCJkQTuP8WzDS+ILTKEMtTTk1z+raBCTBpalQh6bL9gn2vQ/6oU/AF4k
         BxOg5XjBWS+4Ymr59WmlvWcvlk6Sp/IaWRq2UUXfT2EJrVfsB50JILd6u2XMlblRZNTG
         ks3SDmYFoqd/VUhI/FEEivD0wPGbN2KMHpZ3psp54R+AnzxAiPSVmEZDCO49EvkIc/Q4
         HUKL+13c4SFB1Fafwj67xGLPmD1KLPNlKu48QP+50RMk0wjENGG8gWN1VSgVda9CwHKi
         GjdtoM2+ZvhpqIIbNiek7hqcGW+f4sUWbC1q7zfXNZysrlZyeVvbs/wabObNXTn2UpLl
         zNQw==
X-Forwarded-Encrypted: i=1; AL+hErGe/IxxQFB+ecbFeU9LcyuAoLxqj7/tjYi9631akeOBW/jrVX0OUPdQBIPlM2cDKW1EwHbpRROR9M4vqbMN@vger.kernel.org
X-Gm-Message-State: AB4q+uH8t6MER5O3O0DkaHn9BaGScm6ShC20MHYtY6VfxJgtyJ308kId
	yUGbBeFDhdihSDSnOsFO66cEKTa7MWI8OOLm859UHKLkCmM6s8kwAN9tQ1CjBB3E9mBPpdigYPA
	+n7aP6SPes1hACM4NIHOZmroFCcbyMabtz+ej5+zt/hJUrZFY1cBRBiSOQ5ilxC3YN3fu
X-Gm-Gg: AZFdTZep/9TyyYcDsEicSTCqxHQbW1h2lbnhkZBLFsv2SNw0vP2YPj/WIXnTkAUMBul
	KM8mSVGpBPSF4/GSb7OoaT1hwLwGr5JXjJPzuB1TeTAIWLcF+yN1fVXKjX3wfmQcKY3H3cmteaK
	ja1VPopK8V8wdt8/yIiCe3/0izLb0gj5x/iCIvksmZ48KlU9RJXSE2o9VfTM4fQWTtokwnLWyII
	1jPBLQYmQwOPSu5dh2BptTw60oiXXJHjCDrJpiXt1GD8K6WmHI0XnYOiCO+val9xglo3p+01pUf
	y7MCtuW6UtEodz2jifnv9l6RNAIp7lNufM6onLuv9oOBZmk1E3h/5L2Nh0nXwPrSYINw4fEHtR7
	m+gXB00OxgOROw5jJMmcdNinvM2bmsGzr5wcdlzC08DUBe9I0h79an9nkut2K7h1R01LfmR8NLX
	w8Oj/4iQ==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr88895641cf.2.1797593714840;
        Fri, 18 Dec 2026 03:35:14 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr88895101cf.2.1797593714218;
        Fri, 18 Dec 2026 03:35:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56be0a56b4sm53042266b.31.2026.12.18.03.35.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:35:13 -0800 (PST)
Message-ID: <b1a6ab31-2cbd-4edf-828e-648c63741e92@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:35:11 +0100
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
Subject: Re: [PATCH 08/11] media: iris: boot the firmware without TrustZone
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <20261218-iris-sc7180-v1-8-2600d5dd35b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-8-2600d5dd35b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: RZN1ndn0aYbQs0x2symYVeGHbGh7lFVi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX82UFRtrbGywq
 PLchxAjxL1MpVdO0WVKHaewUyUiKygvgRBGfX1mvf9DIRu5OFLsAyhKtO4Hjml3bHp++5E2sXcW
 gR0dyp9qnbng6+KM5x6VtEY8EfNFblE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX4iEQHqyk533D
 RBXhmBw68Ip4Vo0PRUyknKkf0X6bjGiV/8m5Z0IaTc+bKRfYLb6piUMBqXucuZd9myZ1i4Kb2cQ
 LB3hpAybd6MXu681+Ok6qPGMqf6QThWu3JSsWINxoFTK0hxfrdn5jXVgr7YmIuXCcefll/gOWSP
 tf+1H1jjqpm3rjPZZ+/0mqfnpDCMKW7UqZdbPKfxl7nRM/cxTQncwNqD0kcsGq39DmM2jPjve2p
 7d+ztL0m0g8rl8aoG8sxlwioCTULJLmvsOYOQNiLwc2715uFMEDFERnOeqpCj/eL4WA2ENQJrYe
 THTSvwkqHVgHrXZU40lRXZyGmVTV0MdxHBu9ehPOWbDTIYaUiG8RLAkoiAbwDHRhpgAs4yPvLUA
 AJX0qVrMCwQzNmP9HkgQv/rMYefXR55hChNksbvwZyebOrH9oqTVAg3fH6Lk9d+O8WgFLjchF8R
 V+AP6NQ3HJvtPv4lDnQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b251a73 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=mi6WePe_bRBxN2NP6ysA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: RZN1ndn0aYbQs0x2symYVeGHbGh7lFVi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> On Chromebooks (the SC7180 trogdor boards among them) TrustZone does not
> authenticate and start the video firmware: there is no PAS service for
> it, and the DT describes the firmware's own IOMMU stream in a
> "video-firmware" child node instead. Iris always loads the firmware
> through PAS, so on these boards the firmware never starts. The Venus
> driver handles them by loading the image itself, mapping it into an
> IOMMU domain of its own and releasing the firmware CPU from reset.

subject: without trustzone involvement, perhaps.. or without PAS
more generically speaking

Also, this one should be placed before p7 which changes the default
driver

Konrad
