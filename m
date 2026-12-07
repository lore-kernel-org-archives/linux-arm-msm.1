Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636881;
	b=vy+SDAWKL7J5l/cZcKpBKak29f4s6wbEpmsIOtW2w3JB7Qox/UQcLawHPN+faVgauL0z
	 qbfXLCiSoBBtEFWZT4sdmMv7JiStJSOoJoXrnL4FVqTgnIrI2PpqELpapdWyW8hgq4fxV
	 VdLJgDlSfthPYYchgPmPqhUcnbY9DF7hFGC/HdzOs9EeI7NGOUQ6Yb85tsFJksFoZy8K3
	 wO5qLYF5BIobAejF0FAdqpLG0asYaGnwMbomueAJBjllcLk1h3V5ElWlyb+mp1GebwMDy
	 uACyKgVEJPkYJwYi5GL2TNm8KlhlRZBgqczSNtWN9dSY9A4/SUSM7COIxV57fZImm+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
	b=F7FAXzEf+XXkFd51pMoJnhqXqsp6m1SgwOcqQRMRXQ+eAr+ItAI4ZWAVn14+mlzNGhYF
	 SMjKgSoo0WpM6YCEGt8bYs/d86aWULtt9Ngawv4V9ClXiihnOyG10fdl3XiwYauVAFmTS
	 p9pa2oGixqvdYVltKoslAAlNdnay4yT9z2Bpwn5gDPxlF9kJJ6IjXVsY+nlJ/yI0kbAlj
	 Vs+XVgQ/vfaCuVN7WmyLUQzKrPn9WsxFkuSj84xK/hAvQsXn8qg9jUKvsEkBdkzx0QeND
	 ckBeNkaBiRItMg9NmD9aubREgWim6Rq8NLP94LlKlM/4h+ApjsDNLg8OT4+U2B1sjPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m5Z2wuB/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3ifWONT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B76606A324
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B76606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5Z2wuB/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T3ifWONT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k5uG3655907
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:47:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=; b=m5Z2wuB/PDmXYKPZ
	7wehl2K7ROT6gSkdCAXiFuuaiXVnw700jIagoxdl2IgwMx+sWKyhT8TNHJxRnrPj
	48NbBczORPTIXfmatqmkSK7uxLMka+ojBPozy4qpX7DM22e5ToJEEC8ZzXX7uhmU
	hb1qa65C0SQcKp1eLQyQoMHkm1+SQ9kc4M2ha8+rkBlO70w4mNJW7Hv/bf2L0SNB
	5joFhsngtIvpwkeCXMe8EQkxIAxb2DgmDzU/SDDM5ZOv5R1aKe7rUvG7/v2Gzh9E
	ps0SxiOShdX/1jLUjBTcvp20+o+wAYXU4rIvRYFfrkdIKBVARMZtJQcEDi6MahR3
	oFbmJg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxyaf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:47:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94993a54a73so70866685a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636879; x=1797241679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
        b=T3ifWONT+VXHepFvQ8Jr5wBUw5BygIHnBbRJJspbuqn689nwmGyOmnNdXsKVblDFIy
         MNi//OT8t2lk/x8rvtN6XZEP3LdiNDUhYH8HAgjBZ+j4bxCPK3xU1QhAl4NgUi8wzqz2
         IfuSOeRoVMX4DEfX5nwzIr/BUa8PVnWOrZMQ+pKO8QQNDDNI4YbWvtvegsXN3+Py2+qo
         IEvl6iM5esaj8eHCbdFJQrKzg+iOboPZ8c5JxxWXgEF5i6rjvKz4dBMieY4YotC80pqn
         9Wv9cBkj7/uthWYi57C1VP5S54UFS5sxNfWsF4nF0jo27gGFYS30WYhFB5Z6kFZF8Vr+
         +hdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636879; x=1797241679;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFqzPnTckvCzFN/6FyPXHwGHVPYWDuX5jjl7c/yTriY=;
        b=ea0g8zujsJJ4KvQFcFMD/KnZ9V0mqpZPji7VUGSPVNcw6Q381kuUBn6qU66ddc/mFJ
         mGpgOqD+IWbwTRTKoGKtOIIfWm3bi+eGtKhZoW66m4/iGuNkIPsnrwMOE+SvfoeQEXk9
         qDMOlyRBlWcHsTLxOo9E4P74AoKYgW7TfYg//XhVCdLIOvEuskqRKMp7x4KRSBnjE38r
         P9jOC6r+k4DuF+OAFQfpU0DBOODbunHNJKcYWk4kemWkcufQprAeF7SA+gLK1klLZhVn
         tBckgAs5QtjekhCt+qUSwDFAqBG7Tj76eDfeW91FLQaJ4lO5xjKXkNsEdfz847w/7GrY
         3FPA==
X-Forwarded-Encrypted: i=1; AL+hErHajBPdS2ENWPEQCvUDipeZkjCAdcMfZWLDJUsw4qaZ5daTUwrnmd2bxjLtNwJLXAPaB1sbpPpCi5qGBj6w@vger.kernel.org
X-Gm-Message-State: APuU4Z9OagF8owuSmJDffZQ+NdZboUxRKKL7ByRrKsNNdXoUb/gSbNyA
	7tzMHOxosWNXp1KmTJxA7+mHIPZ5VMBmy7Lhtc8kwKORAIPTq9mxtXbGJoooc9fDRTUP3PxNKws
	c3LzAHOCi8YOfFY9e9vZu/muV4dM0roebfesNl6vM+FWLTZYEz5f+Cqak3S1ynkF1BXKD
X-Gm-Gg: AZFdTZcEbNyBmsXbPkAgjXTk7RsVQdE7EhtBjDyxgImOLVE9sAX/X8YxGxwhJ459HC8
	MYBNUAqr83aG3MvQHAW7llwpWepHWrLcVhyuf/lV2lV0w5hTCX2FfTFOaPSqwfDz9OwtNxc3cKY
	XOLIqMccetrRmCflw8QYEX6Z2mOd8P910pj3Cir/LdLRCxSpakRy7iCQGkVyUWJI3a0xIzdQVJi
	WOOd0gzmwlOA8z6RKEg7i6Z361IM6ql8Wq5Fh0N5Dkoo8pP4HGra+4qkq8/kcZpjKtL5LFdPB8o
	DJdhb0immZW/xxlFIQfnlihlXtI/b/oExtKMNnpfatx+jUA0590wHzLqA0hfs4jHE9kQ6rFQ08/
	ykp6dlNV0N7zhBK59phrQE7sMH9YDcAITlc+gOLpWFOQvxBUFC0Zpyl0bk31xNfudJIY3wQ==
X-Received: by 2002:ac8:428a:0:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e4649b92amr115261921cf.4.1796636878821;
        Mon, 07 Dec 2026 01:47:58 -0800 (PST)
X-Received: by 2002:ac8:428a:0:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e4649b92amr115261751cf.4.1796636878417;
        Mon, 07 Dec 2026 01:47:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b684145sm407138766b.64.2026.12.07.01.47.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:47:57 -0800 (PST)
Message-ID: <20538cac-3176-4565-aeb7-d192a0bba5a9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:47:54 +0100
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
Subject: Re: [PATCH v4 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
 <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
 <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: gjr16P4cOj4OzedqgtcH8yvRkn2T6RxX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX/+AMR7hM2HJs
 OJbn9qRfjCRiiKZnGhwFpsP7IvPZ4/7KexkYm/kw6YgAds19qds7enIzgPY183hqCIbQvlpJbGQ
 o+pYNja1NX1Umc9ykHeHykeF8EMu/X0=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b1680cf cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=rTznA8Z9N9hAOBmjs0sA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX/NrvLeG7i3Y3
 PRIgYznYN0zPAkMGvtptc5Amc8zj4Lq77OjssofPerGUEmMNwAqCigHmPRD1dG5jatxVGqIp3bS
 jL/dl6RMHV8tOyGA6hPMr5Xd9K6Y3aUtyQpt1C3aIXHvp8dL5ieuftZGbjBx4Inuzg8hOXYBBS9
 Mf4IC7GHvHxB5saAu/svwED95LJpu0G9kSnhuomP8wuUaQvWX1BYX+lsCQ6MMJgKrRHFUGUfxxb
 /YRxH/o5Q+zKp3ozV/pr45mZoMqS2fb/kTt/e294eg4iWGy8cJvwndK9QOK9kZ7+yq3UhEygn4I
 PM7lymmIkNI54uxb+W9YusTMZXhMe9Yt7V8nBubUZrwKHM1ENZ9QphmbTB2K5b+ycJZVG8ioyb4
 djfld0Xl37UFWVUSeLdBDbK2KnoUtHAUGwwftVsuVZnQFabvkdUskjWMSxjEn9M26vYkoDOFmB4
 o8qHR+sIW6/tOl4GmKw==
X-Proofpoint-ORIG-GUID: gjr16P4cOj4OzedqgtcH8yvRkn2T6RxX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028

On 12/7/26 10:44 AM, Konrad Dybcio wrote:
> On 12/3/26 8:53 PM, David Heidelberg via B4 Relay wrote:
>> From: David Heidelberg <david@ixit.cz>
>>
>> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
>> reads the SoC platform type, subtype and revision from the first
>> vendor-reserved SMEM item (item 134) when it boots, and refuses to
>> come up unless the application processor has filled it in.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

We may use a wmb() after the copy

Konrad
