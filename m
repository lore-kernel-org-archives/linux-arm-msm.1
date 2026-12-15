Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326284;
	b=WMzJqb3/zIGe1iBuoKOru6xLTmkOQEwUe1F5OZ3aYaL8BO2J74bz1ZueGeIzOGyB8lO0
	 6YpDUCoKSx0hU+3X4k3dnz2hwlm6m8BLjevRecSVorbNoTJ/BnIeD5UFTNRkbPl/V887H
	 ju2MmZzXyRR+s0AygcBn4LoIl4TEbB2SbVY+eQDt86MecibHB2vmbYYBmvfQ7Uagll7Lt
	 C4HWKZY3HgapFXTfuiNFToPLXHjo+mHTJKf6YssVnJVnoh9hhjrSMedRkNjWmXcVJr/Qt
	 fUdjSUezXwbLrTqQYhsrL40codDK7RMgO8AC7SWVPllXVTXlxYjeoLan8RwAWrx/hEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=;
	b=i4+VqLcaKw7xkwbkI3iZXMZnUCr7JyxMOLBThpHmUX2k72dFj0SW9IreQXsyOykD4qSF
	 492DpvQ2zUNhiSFsj+vcseMfzfTHb4YfaPTlpcSsxDoBGIWhb3nfjs6Zu2ZVTuzcZnm3s
	 oquUZJqp/w7jT1sVC2baApobETPIWYPa0lQ8p4aiW36Y+xAi1hrtOhfTkNVn9ClEcZD+L
	 WCbNP1IWrhPn4ZF9Gm14RIt3SsTVpQDPFS569dfvv0irz/yoo2eB23oU4EUAAhPWAMwP4
	 RGTQuP3lzN5XTQ7jvxNvk0cZNIA6e0VZCCIo0mZ61hONpmwLaw3JsSrV16lfCIxajbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PNV7QvzP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAg7Hite;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4F7606A683
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4F7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PNV7QvzP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QAg7Hite
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xm5G4125710
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:18:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=; b=PNV7QvzPMlbkN8BA
	N+XkaNKL+rAR9AHbhWx6zHqvYLUYBMtRK5tQUqAPfL3BNQcA/0PuUtXmUzSyBRQs
	cN5AopwvKt1tTQ4Lpl2Wye5I6FokMTdNCbRz/m8LmEQF+f+t08rHUEQqBnPmNrJR
	ZRflvY3bJSh3JPQwGPHbjmGK888/WNiLnK9KDDXWZqXWCKn3rdFEeNSdUnIXKl2D
	38D/Ts8ljAy/a5DQznK0AUiVisJ1TBtATPu1x3styhq3tIuPXt8+A5yhn9JNxQUl
	LqQHas7EI/dBj7HHnfm6+h+AFzcyXESAfA8kQvNYrxuP5B7fBXO+fYHmBpgH/6P7
	dmzN7A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1v9p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:18:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso568151cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326279; x=1797931079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=;
        b=QAg7Hitet5ASBMOcbiyz1yNr6KNIG3pda5WA8Z/g/7CFs7b2HLxtOtPzqvTspIBc+h
         Ek3zZl9ZNWuuymZE96ZoL+DxXNdQenIXdbMwhVcQyzQNRfnAOQRD6hnRVMlChodfspKU
         sik+NY/yB4J6BGmssmKMwaRYX3mGTuDKYVpTo3Wwl2QD9/lGeJzy7ZfcVaSvEgd3LdoN
         dXH+XI7wxyFTBPXJMTnJ/M4xzqPvJRAbfq272xqewebZARRw1DVDHDluVp3Y/DRaL0Xu
         zHFIf9zrwOCxl4ueFSmX+ccstKwdxO58eJFnvbMfm7TXk8LnTRV6kwgoNP/JRx0I8icO
         J1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326279; x=1797931079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IBmO/gHIm02zAMrIeFCp56blcYCLC/M279XY7I9GB6g=;
        b=LgMZgabIPz1ujTjnoOAEbbvyZGbUaWpmZliaw8s0+iO3qkg2e7g+yFixlqwRNbbEIT
         dYsgcNz8u/xRWHOaly65rKpxZ56Wgsn2etWobWahbd97UIbzODovY0dQN/KuL49xx0uA
         fJh08eMV40dC5M2wgg0yEyvEsUsXeOGTEnj9nzDnIEkDEDNn1mKqlAwxyLMfwDLyCxj0
         HA/1/uncDbs4srkngLfC4xCK35P4gmq6TFYnN+9UoXttyCRQOajIvKprlp7knkksc2+0
         8VHBXQXiQdRPuH7E/5PIvqX7OV/qaEFtqey61Wr/kjgmMOMvc5vBEwTV0HA6RtxTXwsK
         cENg==
X-Forwarded-Encrypted: i=1; AL+hErElsPdtAT9FqxBG4heaj3z89W8TsbaXmOLH2WGO2rlt5MHMsB+eGOlZqQyFJAJUs8vcqqUfmuH8OqpECZ/5@vger.kernel.org
X-Gm-Message-State: APuU4Z8+W0ujj5mrq6UmTQyfVEANJLUzZUWNoKC790d6WQu8LKQ+x2wj
	Q3AifCpjZ2Yy8kplH8hZY9a7Dcl5ZcjtRVUwK3s9TJdqQVS2PXPzxbe4doP45hsopVlZ6N8xzSS
	2sppLUsoTodyvVi6pRh7DXv0Fw2e3/rbB7DsGACeTyyYjDISmibbpJDyMq5N5THiz8ekj
X-Gm-Gg: AZFdTZd5XgB/8uJbe9Z+PTYDvl55pPM5FQiVAH0RztbHV5/IZrWh1RjPy01en7KkiHp
	d0fVBQ3X/S8o2ds76cUhoAJ6mOh3Evs0x7cFbFQVcHLmW/0yLJp9X/k7Acf1c/ZNg5bcr33o+ip
	WFZ0FvETzCQuwhD9nU7Fm9a32hell9bmzbCtzVCVojsKiR0VZalwAVEsC2ZoBNYJBYReOC8nPxC
	HmrYvQAZgX8C2h9S3w51N+BcEPW1+emW6VS0li3owaecDzIla22yv6kI4kD178Fn+MPv8liLwrA
	5oo7utNAb7TNmZrvzeVnJNQixfs1+J3zaoq/i45xy98kWG7VwdrL+V3zvhhtxiCgQROqNQ7iqL+
	4yzBHrBaXzEPL7aIu3AS7I7xA4PZoMzaeDKZnIxYas9z7Nj3gpEjuHBwnDd5tz+y+elRX+s0=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr259303591cf.0.1797326278642;
        Tue, 15 Dec 2026 01:17:58 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr259303371cf.0.1797326278248;
        Tue, 15 Dec 2026 01:17:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm35420266b.38.2026.12.15.01.17.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:17:57 -0800 (PST)
Message-ID: <c77b1a72-ef21-4b8d-9f8c-e1ba91dbca54@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:17:55 +0100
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
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sdm845-google-crosshatch: Add
 touchscreen support
To: marco.mattiolo@runbox.com, Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
 <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2105c8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7DrQrguiAAAA:8 a=EUspDBNiAAAA:8 a=p4HHUup9k92wg9ds5yoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=5p0t1moz68ydotlU2Z85:22
X-Proofpoint-GUID: FT1okP4nUij8MvBwNDozZqMk3ThMXhRr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX3Wn53FgRUhMn
 eX6ZxA9WsGp1IzaULzbQ6Lp8EYbLnQrN7tpgegALeGyrafPJlQD2OVeuGlm0xoinRNloD1VVRV/
 2xY/Q1CPzGt8X5JL3QaTuom3ZRKmhxbBYKfkV0YB9VBTchxrlupGhu2MuCeZJgKSrrGuf0RJfyx
 V08Kk3Xwjqb4xWWoEwr3mNOFc3oXfqxgHjJoE/3A583vVmE6Tbw2UDcsrAxhmxfJSm2vvD6kaaH
 WjCv9eaiiEuzVfPW4wOVE2AYvf1bVMXPC1KtPmnveu0TPXKQ8O2OlkjWN4DcaYA7EBpflmgbO9S
 RnS2qBABu/iwGvRdXjkF0XX7/qdXSoak8IVlxeq+s/Ejk72YHztWZFmzRxC9zo+usdfCARwaZWN
 v1mbRVoPdRHCghsflwJpu77QRRTQaQQFm52uPhjoYq1GRs5xUOMoCfYvH3XBq5pM/wSql5V/Fdv
 C4RMedfYrbV+W/s7GGw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX59VQ27vFr1aF
 kDOZP7GL+dafJN+L3gv3Fz3foHB6YZo6KjI2XJzQ/G13Rs0ujixcLB2Zlw1L3g7XO76HOBvtn0C
 026n/a8D6eQDK0D2idwxNxrliWapqqg=
X-Proofpoint-ORIG-GUID: FT1okP4nUij8MvBwNDozZqMk3ThMXhRr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036

On 12/12/26 7:23 PM, Marco Mattiolo via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@runbox.com>
> 
> Add support for the Samsung S6SY761X touchscreen controller connected
> on I2C bus.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
