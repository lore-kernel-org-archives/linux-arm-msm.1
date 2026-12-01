Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118123;
	b=mC44Huo9UVCcAJNvgTo/F59bSRkJVfPcNHehbqXKiLRSDmakH3fG0oIlKu0L5SzNf/tE
	 esKmFApU3t/zPGjcfzpDQi6a+QZlaKF36Ib9Ttzj+v/mbWIRQ6GckS/rLXVgE993EDb/x
	 utvsQvP5+yHNHjJLI3TYLpqpXuGGiwpSZkm4r1HoiakdYh2+rsp69O8Lv+jFa7sbGUxQR
	 oeZWE/xfD7ixX2G9TOHsG7o4xIuFYlf2+N3rvxl6aFIOOC8ej9IxPYaJ6kJtPfr72uYWS
	 Uivh5NcAFEAuRismTz9WSyP3xkWrQpmRPsniAROFhvkot855xvL24cY+YDMb6C74G8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=;
	b=X17kLteb/4BUpzX1z1SjMcbnOi84D9SpCBdBnaRryokNUYbb2wqAQAN5qRkAoNkiAy4m
	 4R30W5gRpNmpW9F9sjrgk2ayX6UPqSHH4Ydaw/N4qvOA/CgxMfm9kMsekGicbNLPnNuT+
	 1hn15V4B1/QHnGsyOAQIDKsJadPXkwnTgxpZJ5TgY6Ts1MwRICq/bCH3KAK3G5Ay5Q9O1
	 3AQjYGIkwqC+nAzj9D9D0PNgrr7nLbrU05Rfc/ZQLsRCA2EnuPbnF4sxbHQ7YJ17DH745
	 /q9Cc+2u+Hn13E6NIuMSq7Vncm2oBLSpbf4GPYh8d59uXOiQ2Px34Vj5MMHqTt+gkgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFyRtrpy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OjexF/m0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABB0606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABB0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFyRtrpy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjexF/m0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18HLZf1044322
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:42:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=; b=kFyRtrpyFDpGSgn5
	GEa4Cx8AFVLgZnmPY+rrR0TbKtJyOsWbpsC8MJtYOokiY6ZZY9thgPegIoy9f1Ew
	qwXvdpS2UtHDy9VSvJIEfWMjKOmJscmyzyVmvabvEnZjr6SDJBw+b/+8L91b6yc+
	pYk6lC8f7dGvn/ZgiL6PUgQ7g5pHPPvOvWpFUA54U2Xcv+7PI4m8O9wkSnnJaDzp
	8pjAgjSnGuHjiR7+ExQGlQcvIjaWsKVh/lf2vSXvLONd60Hyf6ZfMJFkV2Xpri7F
	py82tKeCvkJW+r9bCddae7uBXyFUt7MKcGjK3l74TINCO2ukBTEZYOeDuBEl9jJ3
	ANRFTg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke321r0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:42:01 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212b7c455fso24751726d6.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796118121; x=1796722921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=;
        b=OjexF/m0WEnRDQcIqGyalL8YGjUHiUpNrua+QJl3zifYUnT61Bfh1RJU23RYgjJgJE
         6DU8EPPxDFf4qqB/EX/amHnV6RMe3kLbOwqxVjZFpl+9iy9td/6h3A+PKjWO9vpBh/9b
         hdVltaO4EbUw9DmfWYGaVRNlKWQjnXRbEZzE6u6qczyv6pdHpwEfCMw55k+476Apb9m/
         jNQFlwOA3kyfwarRDbCVxAG5hPp0T0U79Wmsbhvn/wiZAtFidxUUt01by1k34zXZI4gR
         tnxG0Ci2S9Lh+K6edtZQGd6asjhCC6i8aFbv/mxtS0D38p8WvczfleBshzX7XukT0F1t
         x7Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118121; x=1796722921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MhHf/lBA+NDGzHNYzCy3pfwoX7cJ/GZVZc5v/EfhAYQ=;
        b=x+JnW0740quCo0zytc4ZVei6inmPF3lZQSQgKjCeGmROhXXDmlt4pCQmX1Yf9hqfjO
         frAoh0N2j4zrYR57uU6Jlh97IXhJnDy7RIFR03pXdK4UBRIxJbxSpaKh9uu7oo8MNvSv
         z6HbwyrjKA3qXfwUXabfG8/EWx+EpqOruVtbGRWlw1DIeh+U4ZiM+9LiZxIxmFWSuHfE
         rRdBJbOXnOTGs2YmGD8QbLSmi77Fib0eJK15B2zE+oFdkclAnDE5FO+7YrANnIiYfZfF
         k4ZNkyGJtDKVe5FwMBsAxUGFZWLpWDHX5SXv3repEUlwfFhHD14dbkNmDA3wMUT05+/k
         yC0g==
X-Forwarded-Encrypted: i=1; AL+hErHnHe+Di3bdljIvIPBCE6oLwlj8oqnvmOsXxaRSWcP9cabTz3QKEZa8+7hzF4WDdFkIL28NQwMqqGryNHt9@vger.kernel.org
X-Gm-Message-State: APuU4Z9HAm0jAzyH9bwmSuDv8t7WUHqZHiqpLggKMCVVlWJfeJlYEEqN
	uOMyS5Zf5uB8f5B9UXZ2r74ertGLDLJe5t3ayeYdqUrQqN07CFDO3EibzoMJvI6C3q751DMAvU5
	eE6ZiFqGoSZQhNWqBMemqs4Ruonwbs7mgzCSQpUaRvj6L4JwhCI+FUOnuT+WccNBSLowf
X-Gm-Gg: AZFdTZegd12QtCvvKjxhzBoj+jzsKWzKcyih1MRd1pa0M5j4xPbRfv/F2IAxwCwiYnC
	0jUVGoYyBpbz6FsXG1UYEOHDg5KT1uJF6wG71Q/YHGPZ7pleK5L7dZs45xxwbnUurWS2x/WwY0y
	1EVnFNzT/bD6vC8F6JCk+cNRv9pLrmBfAmCizcGy1f7Em4KXReAyDqW0yxhmxUn8TUfJqPXofO2
	Wblkwkgw2gq9JnFj0ehSItOEdrX1X6MVQy63mC/9S6eOULVlj2VuST2s9POVZfiqxdC8uV0o8x2
	0nmNriMVfpFgIFSicAXRKnlN9FGwrHe6/YBIAHMjEGa5vB1aungY3ls76Bhx5o7vzHj9NY2Ysl0
	kDTdiwCp1yBdvY8EpSEgHXZxPlfG4rhpZOsbeKxPwkdED5Bcs8ePasp1t2jJbbEYZkP2LDQ==
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5272659585a.3.1796118120639;
        Tue, 01 Dec 2026 01:42:00 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5272656385a.3.1796118120137;
        Tue, 01 Dec 2026 01:42:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9244sm614297166b.28.2026.12.01.01.41.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:41:59 -0800 (PST)
Message-ID: <3bb9e3fa-7813-4bd4-8abb-19f66cb93584@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:41:57 +0100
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
Subject: Re: [PATCH v2] soundwire: qcom: wait for the link to stop before
 gating the clock
To: Luke Macken <luke@phorex.org>, srini@kernel.org, vkoul@kernel.org,
        yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, okerixx@gmail.com,
        gopi.kanala@oss.qualcomm.com, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130195511.1713480-1-luke@phorex.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130195511.1713480-1-luke@phorex.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ymVM78tUiBQheSdhElq5XXWPVNuK7Nn8
X-Proofpoint-GUID: ymVM78tUiBQheSdhElq5XXWPVNuK7Nn8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX5u6O2luRAeBx
 Au6S3QLiSNYn/DsLbWAERhxBnaPu86lEqZ+VP33HmEr9vlhTHy0vnRVQBmA5tUj8xZcGV2/TgCP
 ZHm/uk+wA5FbqIn8xM7cbikiieGNS/5k5gebO2be8iJa0xlRMnuSzShYiX5kIJJnhIqBdtX0XE0
 9CIsOQiIwfjlkzVezn8Ww2353c1ue3gG5K5dF+7tMKOMp+OKcXYw0fjK7ZDlCLjn8MAVd0gb+RB
 iP/iih6wDY7Ao7qU1WFk7hsleSUMYed4cptAsLrZrFWUCXyl/Fzt653Z2CsDhTS7nJ5np06aYbY
 cp69O0/0AwAjXXTxSlZXTIDqCwcaIAwapi2PloJrDCjysUp0MXt/bwxu+doc5hbGfxQAetalZ5r
 Ts2ejnxj7I0+G+TgeTjI0Z4SGUAVwHHELa9kvrRwyn0N9jmE7xdllIlY+RzDNwGG6j0vSubyzza
 VjVdUx1CgmwLeXit27g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX4UKl3JC5OXkp
 c1wntSAaZ8wZMycWfR6KvQl3sNEpSeeiHmmqksjaNWKaQvoptnjsPHg3Oa0OyNWbG6vRUH3rMjR
 7BhC900CjxZXSQc1EKeunOTEOrQhvu4=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e9669 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=_dRij9bGa7NbiKAu:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=8nCAa18PhslszeKlf1sA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038

On 11/30/26 8:55 PM, Luke Macken wrote:
> swrm_runtime_suspend() gates hclk after sdw_bus_clk_stop() returns
> without checking that the frame generator has stopped. On the ThinkPad
> T14s Gen 7 (v3.1.0 controller) hclk comes from the LPASS WSA macro, and
> gating it turns off the macro's SoundWire clock. A trace shows that the
> frame generator can still be enabled when sdw_bus_clk_stop() returns.
> 
> On this laptop the speakers sometimes stay silent when playback starts
> after a runtime suspend. A failure may leave one or both of these in
> the log:

[...]

> +static void swrm_wait_for_frame_gen_disabled(struct qcom_swrm_ctrl *ctrl)
> +{
> +	int retry = SWRM_LINK_STATUS_RETRY_CNT;
> +	u32 comp_sts;
> +
> +	/*
> +	 * Downstream only checks the link status from v1.6 on, where HCLK
> +	 * and MCLK are decoupled.
> +	 */
> +	if (ctrl->version <= SWRM_VERSION_1_5_1)
> +		return;

note:

if (!(ctrl->version >= VERSION_1_6)

would be more robust if say v1.5.7 comes around

Konrad
