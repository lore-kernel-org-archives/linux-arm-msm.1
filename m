Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337652;
	b=DrxM3mvfCkSAmuuXNhZAmCAlZFlItGFPVPsQVWf7Vph4KsAB5l7SZYwNPG6F3TechXn7
	 ELNEHF6cdLELLpJDJ/IUamtpUFHjt+qqHkPdtgDbqQ1LVk5TyOdpuXmwfgcY9vIpWX5+O
	 j9Nxp+v2ZBw1xrSRlH+hyfONpgbuV+jXQTebanqRXS1HftXh10ivW8R67On528/D9v9FY
	 JhpkRbtXacsiyI6YT+YnCMPM6VcpNkEvWHrQO7jOfJEXxcOsh4SkSALOnPx3Ny9H3V+dZ
	 tP8aJAahDF0D9f0QTAZs/SFQ26yI+MVNb/7AnsXfLOd+zs0kuWM3+FilPYxb/O/0w6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=;
	b=Rd4ZnRtrLegGQy5lM+RuQacv9liVYzbsK+p8XfhIr1fFua9wa1bsM45Vnz+VNg7zMbnp
	 CPEmRxhjz7PPmXfjkNq3NL89NBrOW1XHUh5Zlvcq4xJirLHpt8z9H4FnkKs6/eVLGpmPa
	 1A9OW8H40r2aduRFFUbQ8f9zhetlkZKDoeXN7alX2pVPZIh3ZLKm5VUCBFmBZrmFJish1
	 sIQ9fTFB1dJH640YJ6NYAsyB7GbyIdi81MB3Dn/bjHpjM7caN8HC8Bwj1zVGtPtXLiw2H
	 CF/gLxZfN8LyNCyrTDe0zxvfGb7eQg6SbTvTOWTv4t/wJeqjfFIUMzqs12xwCCBcE8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZvyE2eo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXfit21f;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D51606A329
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D51606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZvyE2eo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXfit21f
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA3e8G145789
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:27:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=; b=jZvyE2eoo59zO9zG
	lU5Ao72Y9aHn12lpQxB5jv8TPoupOFMwRaeVd2RUR/6FWetT2U4kIklh5TxrLWYK
	gBDMH98OgA3953Mvd7nJmSLiYPTUwe298IuP4Xh2z70yX7KZ3rrxEzQw3q86bYfm
	XKi6+wgn5IQojmoh8RuRL66TyqCMkoxRHAP0OyhfT6qNBwsfXV8azHsI7D0GiPvL
	F2M0gyoFP38trVTvVGQrSKoEKPG4LHs9QyfE7SahEgWeSCm3pFRZSjw/H1jVaZdt
	Pnp3CJhXMQ6llPwtPLA+8VhdrDancve30uI+I4tlqyZaRqtaQSQ/7Q9EGlFHYk5C
	fBLVIQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhw5k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:27:30 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so807171cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337650; x=1797942450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=;
        b=dXfit21fzZvezdNbhggMEdJcGm6i0TyUFFMcnjURoRy1rcTHUucF/PdCRxz6lKbnz+
         sP8P1Oa2XHZCMr8N0ozQYpY4Y2bGAy01yzipX/oNsvXE7ZNH8ckc3whOhwrbZoFG9r2z
         uyo04cRn3qwStoqqwcZk+AxuSMnsA4cLi2NGlm/dxuJFiS3FzNLZka/VNn5svWhJLhfd
         uvURl2O3fYVf/agEyrsOxRqQoitM/avkUbIjFVCr2rxsSYD0YxbVLWizOSEJfjE5OKtq
         Vth2g2YVjEKlU8YipUkWsWlJ2QV8WKwD9e46NiFVPEf9QMJMVfupm+caEGeSmfyVZOWu
         0+6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337650; x=1797942450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=;
        b=fZJ5PEH/IDbTLGULSea3ukbmxCukft7v5op91A88cvmb8FV0EL6+3RnOhMnqYMbkMK
         T8yjTelpHqLaMKY9oNDX9kEkj2c2zgUZOUz21sdL6i4+M1MKIf0pChZ7mDolcN/yWDLK
         /wVmW79Bc+6odyGB7q/nJOyBIIKx6XROaypJm4g9urKQab03ywaOUODa7R1h7lP7hxmT
         Ajm16+7956VZUIHI/i1zidc0MwuRDDOoTf/ADCsbkiojt/6ghtYlVEjeMMl7edd39MGE
         xdII6iZbTbqYdHwWzbfo8D/rYP8HDLa1bfwYkxWh9Moq9P5ceqXR742hYtreO9DFtf/t
         5yvA==
X-Forwarded-Encrypted: i=1; AL+hErHxRo2wdZm6oC38QPXnbvzb5f4bHLIg9SvhaZo0tdt7b5VXrHfjLjom8VSZOq3ffcoOJiFq+1JK/xhHjT4Z@vger.kernel.org
X-Gm-Message-State: AB4q+uHOr/tHklC0RLfZz3Ni1I6FSXDfbeTLPIahpekqm/hDBUMeMwUg
	4am3JG7gYpkefHRlDWICWE4/fp/JHarXJGNW5e6HNmBV3xw4EqGd1srQx15UgL7PiK9z+PU203C
	edEcndPT/f9lYEoRnu52HhwM4b5eTAbrunfuaIU2ePlBv58bPmdmswOkrGGXnw77SxJKc
X-Gm-Gg: AZFdTZeSrIe84zYfDUe3u5MXXeBa+2qrCFdTBqeEdmJftt6rF1SyuvGCTZBacYxEagI
	HByvssGrH1/OFdfHJuR23LOk0vFd7RRuEN7RasQdWWiPejkcf+/g/ufQEvNAX+34lAvE4Qv14J4
	YF3/R/6Gfi1skawFyQ9jZ2DPw/24AK6jNhgJAfqVJ55w/uJcDo5q9RcndUoL9aV918jAmfNYGN+
	I4Ht4pLn7HBH3g3zwvvWYHvop7pW6wULjWtEDFCGJPHtYt6WJwI/fEAICLbOEkPOI7oTnre0az/
	XARomwHqchjeh0yWLQiF5uZAsZmDvDWIeGb+yN6jnUKlOKRWpy6sXvMrRAnlJD1V5c0UmmVKYja
	rKmFYtcVRIcBhcg/O2ptwHa+RQYPKlv5LB+7ulQyiUMcy2XP+T9U9/64GyXK34rXSO+TjiRc=
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id d75a77b69052e-560369c1fddmr11461361cf.1.1797337650156;
        Tue, 15 Dec 2026 04:27:30 -0800 (PST)
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id d75a77b69052e-560369c1fddmr11460741cf.1.1797337649639;
        Tue, 15 Dec 2026 04:27:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm52694966b.69.2026.12.15.04.27.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:27:28 -0800 (PST)
Message-ID: <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:27:26 +0100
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
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
 <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cFbwwVRYIOQn12FlUwS8nPvDrxX-lSbV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX0K9RJVqqIH5e
 gNJJwyfbpona4Us2ZGl5YWtYAKRl//V1vgSxEMltHDRM7UdKk66uI5riFQ6kMK5PeW4DZckU+dk
 RpQ60MU322WpmfORFo9+AQX24QKKm2KV2B9A+if3i2MXljiO00wzGNKqmWNLbaKwISFEsr2eYxC
 Sc9/LEclc3h6V9hjKRh7oxf8EZR2LI4VIL9E2jD73egHyWDWStOpCin10aZ3p4gKrcmp0L7JxUi
 qAmoOW3P3eOym6kfSJW9SiAE8Rml4uX+pCC3ZsJDEHn/taxpoMvf8pq5gi63muy06uVQ9WydVQE
 m2tPV/VuV+Po6OqB85nF6MJP0rlDf+RRVC0INfvH5hgyKE2veTHru+Ci0Rm+IIDJmXkwGYGiBCG
 e56V4i/18iD/1T+fui+Jb80J1VLnEY2/pKdpbOd6zfzDD36UW29DUnkqYqw0PfukHDb5wMQNNVc
 B0L5EcFJTJgHQIAEWiQ==
X-Proofpoint-ORIG-GUID: cFbwwVRYIOQn12FlUwS8nPvDrxX-lSbV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX8dXIJxGeKHxi
 uSWPtGBD7uwIzUvEFt6V4pX6v9JvaHWAdIc26yFDIdTQPZroLfr7VR2Xh84PG6Tks8/WqBhWoxq
 Sn2MsZMg7S1NGDP8PGqoJL+NfHVIrHk=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b213232 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UwdpKx-fOaSEFqaQeXcA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 12/14/26 10:47 PM, Abel Vesa wrote:
> On 26-12-14 15:33:11, Konrad Dybcio wrote:
>> On 12/7/26 1:12 PM, Abel Vesa wrote:
>>> The alpha value of the Zonda and Regera PLLs is a signed fraction.
>>> clk_zonda_pll_set_rate() accounts for that by programming L one higher
>>> whenever the alpha value has its MSB set, but both PLL types use
>>> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
>>> For such a configuration, the rate reported to the clock framework, and
>>> so to all the children of the PLL, is higher than the actual one by the
>>> parent rate.
>>>
>>> Add a recalc_rate operation for these PLLs that takes the sign of the
>>> alpha value into account. Use the alpha width of the PLL to find the
>>> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
>>> alpha value, which share the Zonda ops.
>>>
>>> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
>>> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
>>> Cc: stable@vger.kernel.org
>>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>>> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
>>> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> ---
>>> Tested on the X1E80100 CRD, which boots without new warnings, but does
>>> not exercise this change: the registers of gpu_cc_pll0 read as zero
>>> while the GX domain is off, so its rate is reported as 0 either way.
>>
>> You should be able to test that on an x13s if you have one
>> (camcc pll2)
> 
> Already tried.
> 
> The OV5675 uses mclk at 19.2 MHz, which comes straight from TCXO.
> 
> For camcc pll2 to be used, it would need a different sensor.

Get crafty ;)

- F(19200000, P_BI_TCXO, 1, 0, 0),
+ F(19200000, P_CAMCC_PLL2_OUT_EARLY, 10, 1, 5),

Konrad
