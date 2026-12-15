Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333392;
	b=Yainlzu/TMzujxGCRBOulpdvGV4ZxeqXgGv5jaw2We4j2Qo7/+wa+z9BdIIjTd2+eCfp
	 Q3LN0wzNZoVW3yadNkmmE2e62/49N2vCjGje9vi04OAq8G8lh/zcp6/UgQBphHMYn3tsk
	 1pcdtN7MbsHIICSluuWwYRgt+22GMqMsZwgMj2deXc6Xe/Ye8VXAvtkpqZn282/SfWhUq
	 Yb2vgXgJ3FLD40aW0JWVoehJHspggZPO3hldY/54CPbdJMXMW00ONvqyeHDFYD9q3dOPv
	 M/ZY4T7Xg+I5pxbxGtCMcZI83LSRyw6uh3tva8SX3MxRgPa5hHCC2Jj6kFSCoRztDiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fa+Zbl6n0XGJwQK9SLas6ROovAoBBC2WNJ6wudsnhg0=;
	b=FBzDmTcPCldb/nFBH5L6C3lJbY+fT/g0wUCKySYQxcTp6cLucCQXVGslawVyXLJhmmar
	 21BoAyfyq7eHYV9VDU3V2G2CGMzd/kBgviKEoXNv9G81jmy6ZU2lzI/cBnX+wXgKTpPa1
	 zPDTP6F4+6uvscIJL4xwDYeAuDaJJxqfcWUwNyqPe4tccGi1+PDuhIHEOVi3Y+qQs+E1N
	 tFpd1CdJ4EM29OhHv7KNyJhU50jHNyrMJuJ0kdk+RTdvv7V7ffwO6U5ldp7co1sB9fcfD
	 cXrDUpjRaaRODRz/XT7sOFVZgF9Apo0B1zCXDDd7FaTJDi4pW7YngH/PFs1ndPOtrug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKFEg+Hk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIHmy+9L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBD7606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADBD7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKFEg+Hk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIHmy+9L
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cucc3917746
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:16:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fa+Zbl6n0XGJwQK9SLas6ROovAoBBC2WNJ6wudsnhg0=; b=NKFEg+Hkq1fLIrVl
	HLDwgG8tI0Q7YD9R9GAKnz7LANP9kKVnDo5+uabYtnQu0gtyYAyqqxBa4o0jfwq+
	yLiDHb1sVr5YrEOJOAnS7ahvwhcqRrwAQ9t1kL8gN/bfiH+oxM/w+jcS0TvbN38T
	ZxPUjeqrpLD6ZjUxExMUQNhLSgw19FGgL0is7RSKdin1btFOcvYW9tT2a1BYjAbz
	5DWaGkKloh5IvwUDXPXMhiGW9UmT28kZck9zgew+FK+JpFv13TkLv9PvgCPbnRZ1
	Dg+skdSHmQhJFm4duJE0xpVDwf3jZ3dcBYR1qpFsTDpqUKbLwvEI1ticIq7M5ywI
	lGFkzw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgs0v6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:16:30 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9460411fce4so3331385a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333390; x=1797938190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fa+Zbl6n0XGJwQK9SLas6ROovAoBBC2WNJ6wudsnhg0=;
        b=SIHmy+9LQuwBXA2wRTO5Jl52muaeJw4Dh1UC30jOwQuL/4RPqQDvPRn4kQdzqE8lXJ
         jWNtTKQgyXBy1VuvIS5FFrjkIrF21unWqc4bgcQbjihoz/p0e3yV0AyM5HLXwzG8jYr7
         gDBZAA+D4s8pd2LAM8KmlvqC6Q+zbh9H+72o/Dr/LCm3rlWl1zQh/qpMPM0DdTW3XCdc
         3UCsQCQUftQ291j5PskolKACKCORQXH+Xj1XWoMNcaQ/W6/RnXlzLBy7JO/NRJ6TUiId
         TwMJkro3DzPguXv9PTgRkQyLZq/bSAzkH7I5fh/V28jTMakJrJzya2yZHbgBG7bFQUo5
         yobw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333390; x=1797938190;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa+Zbl6n0XGJwQK9SLas6ROovAoBBC2WNJ6wudsnhg0=;
        b=DqH7lq+SXYSH50Ued3RPU/jCRHZRdAjlkexB8KS+ybizCAUzqbPzQZgSmxNDKFr7k6
         LbKJxQj451vgtvQc7DOEJUyCDTdcZl3tCQG0xApOo8lI18f6H7xR+50H17eCRcgnrPwP
         3AAuzwUI40bUWrauepBkJYR6VeIml66EeLALrAnG1cEQJVgxv+uLxo2+ZfCaCSX71KTA
         jcWXngiBJ3otDqfyu3EnkWzlO0wzQcMONvzuJ/HaYovvUJZfRiJcE5NSvHNNS85Pd+ab
         oo+ZlycrIaoPEaJYd5K3mYLPfFpIHjTZCyJxkO4XhdHcyBnHuxdIWR52+MrRQUniCKpy
         75mA==
X-Gm-Message-State: AB4q+uH4oqJLqwPhNW3ujIM/f45HgWFUIPMLoQEbqZzAno5BhWpA/LQg
	GT9p+dV/OMxzr7U+suzM9fEr8n7VaF0L8Kv0HoMucMI/XZ1nSOJm5cJpzC90aMxVicNxMfXyYyk
	Tgem0CBHc0NtTC6vYOjMhcBctgFymjETlMiHVmp1MFgktD5jPiuoqfWxXF1+JZxnIqsoh
X-Gm-Gg: AZFdTZepxhkzscJuB3ItC6y+FzALA7cjfaBpAFN3hK0mF9LxttYmvuNfI+Q5+/t3Cmw
	RM6NQpltBg7eJzcxdiqJCIdTYtgBTm5uHuiZF7l7QkPLI2gqipAc/rcHBnBIfyvHvPgQGtT95TO
	6o5MXTT7ljr/EA3oNJgMmfooGGMHxKnIQ1SOTTlvKq8C1IMMKA6OoPP+xcHhxGKGkC/HfTNoaAg
	uiwAknHnkpbt0zOt4RbsUkYF7fDBjrTMPvzDlN2maUmX6KSuq9GEIP+WTktK+fZ3KD3AUK7riuC
	Qkcg6NO9abHu8HEtsahMm5ZLlIu+bmoUtg5OFTjWW5bwvu/w+dyHTXGHgk8U01VNNz6BZcpqDkY
	w4ihdFNK6K7RNsN/bIXJyXcpIEHMW3Lp1K0VILtM6n9uv4ckJyZu2qyJnMGGVBFQkNRMnKKw=
X-Received: by 2002:a05:620a:a8d6:20b0:949:6e6a:e85c with SMTP id af79cd13be357-94caea3b95bmr287756585a.4.1797333389997;
        Tue, 15 Dec 2026 03:16:29 -0800 (PST)
X-Received: by 2002:a05:620a:a8d6:20b0:949:6e6a:e85c with SMTP id af79cd13be357-94caea3b95bmr287752085a.4.1797333389390;
        Tue, 15 Dec 2026 03:16:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f4ddsm558521a12.24.2026.12.15.03.16.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:16:27 -0800 (PST)
Message-ID: <dc58e2bc-e870-47d6-9602-2180ae4f4dd8@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:16:25 +0100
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
Subject: Re: [PATCH] mailbox: qcom-ipcc: free IRQ before removing its domain
To: Lingfei Cheng <chenglingfei@foxmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
References: <tencent_93A64591B06178F8E2B27F582059C0187409@qq.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <tencent_93A64591B06178F8E2B27F582059C0187409@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: VLOGmweIW3sngcyQTaHd4_uGYy2LD3SY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX0eHnmuamSe9j
 +DUa9db4l0/Z7gyR8HmdJ5j17pMFyZgsz7QX4Dd0GAvQGvQAn3PcfMhOecAvPIb0hYGhu2/Iav0
 D+SqBMLk+1BbIRWnINAbPlYq6+O102M=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21218e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=u2q5DmLJ93ARAzlZc10A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX20FhG5sI2MZ+
 rKprDFFYIevHTvknzYZK0EMNAY80x/xtDAsIhrlgpUEC0pdaVdSd9f3mzrjL7Pg9ngCOlo0BOh3
 5IsfzcdrFzX1kTtZjYE2wm0I1rqYdiRke9CdxLvchQHsUDWxo8+kL2XrWVJ9Pv+ALbI9wEGdn1M
 +EDDP1/08oZ/3ts2aYdhC30SoUnXvcYNRJOghLPtuxK5jgs4JjpZAmiU9m/hgqT9A2dhThcPhTL
 DE1LqYxWCsL9az+6nW9yjj3jBycmQJuYGeMQLE0Sg/Ov81at63PGdcCers1a/9Q/1L1O4kVTP4u
 fg4t0S/SDwATmT32kkkCHg6FzbpjtAhQ+LjYBafXT90vcoCC2onUWKt0tJP0W1nz2PBdbtrrP89
 n+H9rXb3hv0EV4pdeRfAKIWZ0mFGmg==
X-Proofpoint-ORIG-GUID: VLOGmweIW3sngcyQTaHd4_uGYy2LD3SY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150044

On 12/12/26 5:06 AM, Lingfei Cheng wrote:
> qcom_ipcc_remove() removes the IRQ domain while the summary IRQ is still
> registered. Since the driver uses devm_request_irq(), devres releases
> the IRQ only after the driver's remove callback returns.
> 
> In the meantime, qcom_ipcc_irq_fn() can pass the stale ipcc->irq_domain
> pointer to irq_find_mapping(). This leads to a use-after-free when
> __irq_resolve_mapping() reads domain->revmap_size. The device lock held
> during removal does not protect this access because the IRQ handler does
> not take it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
