Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204893;
	b=t/OO6dfACroZCvABxUucDWdW8idtWgHhW56Tt6et0SUTeb+iHimeD4ds9NtcqrWRlR5R
	 iFKom46w6RN3jZ0AyaqklL7jE01ZRghSmvgyaoKvKpeS7E9E6KIX++6Y47JOca3yN5QYf
	 xmBYV306pn1dmUWM4vkkSYUvyI0HJPt0HotyIYgMQ3Mug8D1DVKvJTCYIKuWapRTRXI6Y
	 NEmEd9D91cmf12T8ywKpR16oqgKgYDj3WFwgxcXs+RBi0ONtG0/b79JvutLBjCfEHlAyb
	 p/cHJUF2hIb5i55MqLzaivzj03rbDVFpwh6dVLMW3PJjdtG7DrnKuebBaajZwKfExPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=;
	b=VFameiXZT5ZSD00VYv5WvIZzlgVjO6Td7GQ73AeUp+ZNP+42Kc059i+dBmK2T0rEgubX
	 rKj5GJt/QVjRYsvL1z8TVsIX7lws97golVL4xYt0iq6f+m/LcMnaBbfYJaBnDaeCeYYLI
	 uH4JBc0mBZ/0Wfa1uFZqX3ZAuJL/UbSaYri4giXpPedlctJUJlAq/Nf/6vySDiHgIAPOG
	 KXjDJ7rEgBctGaSqqtqeVKUkCDzenJHEvTC+aHcaTwfRcDRVU4p9LlLJMwBAJ7/nxdbuE
	 6v3juJNsqzlbhNtuI+JuLGr8797qgfpZj3B+lYk0li+3ug7BQ0d8lMjcpHRFVuZ5Pmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d7x5zgDI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNYuT7f1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295E3606A327
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 295E3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d7x5zgDI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNYuT7f1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAKx2383079
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:48:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=; b=d7x5zgDIZBBufYuc
	OwnEIlwQAdEiZrCr0JIa1LbRkhzw1AoF6FzfZWplluG9vFAgi3fr9wvhAPNS1GJQ
	NDlc50iH42C6TndvxQFlY3dzlBDDhVXnbgvZ8QKwvHqC1Dk4Nn5+5RfhstnUfKE5
	DdPU7moLeJ9CePVv4bpPh9nuL3zfOSrVVaOD5GPZtcmI5Go4pV2XtKA217ghZdM/
	5Q1eWkGZLChy3prFVw4xaIjCxWWetYSTOh4ADzfUWnf5BGG4/AmbExHgzpJTVJqe
	i3Rvhc5v5tnUonck4Y7GldWZiyO/9NvaqbGMNbQhfZ0c4jcHvgn/eQRTLrR8R2nY
	h4eZKQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jp0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:48:12 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc6fc65ebso15576041cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204891; x=1796809691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=;
        b=XNYuT7f1PjIoALOZnj2g4cfnzLEL/RERy+WoDhOyn6iTmJldRu6VtlOlApXT009sQB
         JxWhYysolvWAtwAputyJKUe8WP2WXvtk2JZ/cjBLeyKoqQ/IIvwOA2f/sgMAVc0uhzOB
         3gGZTGI30tcLRNeXpsPsZ4vyFbmy2+yHxGRpQNKE52dZu5iSabWvibBTMKU4tMqW32Q3
         g6UWVdQtYWFSy5WbXtLolzqeL8tM3vKRFGt9JGIDfUzKbv3bQh3+8ncWcBNk1JahSIAQ
         AKdyQeFEJ05+UbnWddnfHf1HySbT5CxbCRzSGqDRN0GFXF7NqiMzITx5ilj7oNWGUyFk
         t/ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204891; x=1796809691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQ2jP8tMUgycHXmS1TQoSdtPjxMGbmg0EHM5Rb/m8aA=;
        b=dS8tbDtqplax+WjO19jZYdB45t1NWa+88sJBfjs7QeeP1ExmR0tDQcR7CegUskxg88
         pxGtH+Jq9L+2fvlOWl5zXxSF/eY0w+O052EOHR76CBkcEyrCT61QLFXKOjiXmXBsCrH7
         3khsRqV09UjhyXIMgyQak8+OPsodSpWTniYEKlrfXImqGsX7r2eYBZQCnf/ixu3hjxvD
         tOsqc0SCsWLaNULuc1fyXeBTYnhvKUQ868JGW8SXgNZ6uyiBOd/K5C+Hak7C2lXZZKb3
         ao8I1CNnACXagznTu63aFRO0A0EhoeD0xsMQrus1tlx6PhsE+iL45RQI2EumLyiTneOb
         7rmg==
X-Forwarded-Encrypted: i=1; AL+hErHw2OIBMeq/lmM5XKtjb+/T4vnNMtsYd+ATyRiFbObRjA3ZLqPfLVqakRZRqLoNmr2qaMRA67AaWK/4xJgG@vger.kernel.org
X-Gm-Message-State: APuU4Z/esuSILSfX4Hpv1BJNSZ1K7LiEefsfpKYhwERSnekIBhn6lG1v
	yfNNHPtHwqdNbMvYtstN2qBJypLDcuM1Nv1koV2c6AcvtP/36Pd++4LeN+wGpF648LmuU99uoLS
	bxAC656BJ3H5BMavl6ntx3ANEV6E0vEcJKi/SwjCXdvotguUBEZZwCoVl/uA7R7J7tz36
X-Gm-Gg: AZFdTZdNfRYAnjmmfy+pvkaBpCISNYXvazLw7NpR+1k0xT9fKkbseTynyFGq885qjus
	A3G38Q8jVWolIftMeRdHl7fik8EzBKyVNUdORMaJbigTuffeRhza83R55Jq4KAzhW85aRWF8FyC
	J2LoINdYw0nSuRVTmvfd8tYeYhXQZWk9ByqVFBQANPylv1WqmNogEa7FqSYHxmjgUqUeTADWXeX
	MQJ2gdcUcSj+3wwJevHZ79X3UEZ0chR7wf/2DXWYB4rBD+vxt2BZX7N/8yKmiOetQXoDTyfB6LK
	vHPQ0Vyqcw4sIkk3a1yZTzJcuQJ/DM4mbKrdjd8WuwviWin8YNOsR+PHmPhLfztfEBeMPMwEnij
	EkY/S7HnDcDw6d3b5eW9j1a+QATAy+ItAZgyLZA3zKNlowgFmO8pebN+Vnyuvr5pdHs5EWw==
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55d76ad4456mr702927241cf.5.1796204891442;
        Wed, 02 Dec 2026 01:48:11 -0800 (PST)
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55d76ad4456mr702927011cf.5.1796204890989;
        Wed, 02 Dec 2026 01:48:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:10 -0800 (PST)
Message-ID: <db2e6a18-fd18-4ada-836b-31fb5f318a62@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:08 +0100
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
Subject: Re: [PATCH 4/8] pinctrl: qcom: hawi: Add gp_mn pin function
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak
 <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-4-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-4-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fe95c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=xDbrD9B8qli-8xHKDEMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXx+94Txyi935m
 5UDQDyCaDCK+r3VTYpuDSuvvVe4cbseadJ8xfqwqlXya2fO9hcvB8foVGiRF9D7pPhozV4U5ztP
 L+O5IWqzAdZRLbPrxjq0b/2BLERrdtQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX9agg2Hh5ZEcm
 hR8N2kCac/+sASvX7HVKv4/NAnzoP28B/vexH3LY0exURVl7Bd2i9YIy4K6u9iKbSL6iKaW9jV4
 9HjpPrZMdNlfhXaiRgB/k6fxUE2hvg6jV6Cw07gafzRSXBpV+q5dZVlVnM1myg5CEUBbw+YoSvN
 lG+zOxg5QI6OBE9z5q12/60Y7s1+Q9P545ryiKqhfZXNfdoyfZxONE5h45n/6swtILSC6BPmW5A
 rgF7rmrewdiCwyMhl5/ECd3i32M9quhdrRljICvE8b8IN6Mx1lmEzfN3cV/P/IRzbCc3bre6qk/
 kuVkET5BMir51RWtXC/YqMWDM+HCdCUnKzZ1sdfAjKyio4Wt9hR6wrh+Ju42AQkF6/a6NelZKhk
 FRu4Jj7B5I2Uzoe85YBsn+5Jtg7gQOX2QfzCDRVbEvDXewC+8drSXjRrHfNXovFiZ1DxpNWipng
 5Xtk8+qu3ubPgaA5xDA==
X-Proofpoint-ORIG-GUID: ySll7sQXYwi6_pMJkjuVFGEijQhZsN3F
X-Proofpoint-GUID: ySll7sQXYwi6_pMJkjuVFGEijQhZsN3F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio53 (mux selector 2) on the Qualcomm Hawi SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
