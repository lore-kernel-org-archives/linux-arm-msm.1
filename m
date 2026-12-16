Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412557;
	b=zV9evU2KdczmfjGkd0pDgC1tMVlT8N4s+7uyJbx/UIGgxpjwh0I5sy9VTbq43SyVInz+
	 QM6r5L1n3EbCt3+A1IIgMNrnpZNJgtlkyCo+0uBHIBGcb5MrLBQn4kVReveqKflj/LeKd
	 IyUIfYymlWqQuXkYGJ/aQOvS+l+Zr6ZC1VAf1PE2wl0jZVawF4clDkn6UPTtpuR2yyvNF
	 BfNW/ADTN8O8YOUlPxEB9/T9wlnOGN5E7fQOOQgXs9J2Wk8S8PBEFkMD9TmZGKNgz1nUl
	 TwZLM8+ZqieqRy6udIguKTmcqePn9Bok4FYk1ocJLYv+JQskznrW1Ux6uNWxiX89TeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
	b=cD10329LSYwLug3PxoJkB8HJ+FtmMyL7xLQLLX3ti1ijJcweTnqnou8SBedEIER4IYqT
	 ZtKhEdIsCrnOaIqAQjXkzx+ZXYdSxMw2b6DoewGW/AMiuodWBqlcIKVgdn+KIYZMAO0X5
	 EApxm82WJuqIY2i7johNYieF5Mu2EO0/bO9g+rD1txDou+JnhDYMZZ0P6XhVS7sGJPh14
	 havJr4bK05iM2sElFdkTk8tCGyvyRAQCdg8v3XsNj3nx3hXQ12BnECYplksMYhHgRUGrw
	 BOEoWhapqBey3nOtPsMV+zlhdepBGGfTiz1macVDWDmBe1uEjHJdJvBK8X0H2X/45XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq5znXbu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCqtOUkZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C87606A324
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C87606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq5znXbu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCqtOUkZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBxm423363
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:15:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=; b=Gq5znXbu2+kh4pCn
	hTdV/wzweLt4n3ZGmYsG0ewMQx1z9QJ/jTcLZfpI6TXft9aQmCzi5KrJ0/ts9zy8
	ZaZhOeDjCn2CrZJIKUpVHjqOoOybC64fRbl6Y4C5+Q5COAeewzuhWskZ3n1PEosJ
	2cnqGtGi414JrRvIMGRXLxPyP3eKpzzpJMBUvl3i/V/7PEkxfG/KPTPdA70UL3n1
	tVkEqr4VREpftSv+UdXJ23ogoQ37zGODpsFirKggGVTEPd9xqKLjzaWvPniCzQ5W
	UwwTog86Ap7n6dyCEi+ckF5J6meHKAgHmCrodACvsJ+jheTTt1Ouxnpx2ntJfkdC
	JeLSxA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1ruxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:15:56 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2273871cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797412555; x=1798017355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
        b=XCqtOUkZe5gjyi1Hraz1luItq3UB7GNjuYdZQaV4qRn4dsFnRXvLKs2NH7Btjq3Hqu
         ym27BtJ6RicW60/D8W9XKSZveu6ggf8PCw4ah6cB/4StJvno1UrHqo0DHBWRnJRcc8lP
         j6rMLZTJnZpYnlhTbxrcww9kJkNar1DFfDcBDrCG42rGI2YLu09M5v9EHKwGi/5Po7ut
         XelkGmBT6vNLTCtDr0PWvtogpGxd67HLEbRKpLmqUAZEVH8ej3QP2sfrcxWqrBbqz5vu
         oWuXE+AawsIHpwQ5vNHDPw0xJH0I9uysusO9D/9ap0Tq0uwtjk114IbNS0n2yIcN7Mnz
         D6Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412555; x=1798017355;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
        b=mS+qGMoEY4i0j40zaFgdZW1aQILIGht/3cLjopn/DF4eGCSymk+RisYTm3xwdmoKBq
         QZ19IMGJW1rPDD+lecACaCO/m6HfUTXhyrYW/ThnEgNxflm8yfk5hep1xSg2NngwFvUP
         rb5WDC7d4XSzOtbqPgjL3PURhNjoALUakeD9F9fqkWNwk/5jzAldzIEtHZzvx4eD9sGp
         dwm/UAtq/9vNt4ABce0HGE1S1cWfTuZBP3g0dzuONno3FXF1Om53/qfurzx7Otd53BFy
         NbnRz3CT0AuVtfxpjeJv8r7NQ22K8hmGJeS+ijnHomxLjp9uRFnk6s1KD1YpOf0Be86B
         dW6g==
X-Gm-Message-State: AB4q+uFlAQPRRBWOgRc0Sa/UkH364o5pS80o7hPKrybG3RzJdf0qsVET
	UKPfcS6Q0WmgY7coAldoEGnDTxupS1TenSSOgs+DAsQMx1UfXAUcnzc269RToIKtOKOrYDOv/2u
	hKe0cy81RGKZSYb8fbBwmCJr/s3PzGGCQTnyi64H1Vtvz+YdWjfv4LevL46A6RO+532Ll
X-Gm-Gg: AZFdTZc8KtBxff50d+DWBRmU/y+WJxcNhcDo3QepxJxK20zhg/ulLUCNYa1yw1wCu7X
	MbRwMtW5BL0IU0lzc9s3uXmuY2vm9GnPMu+l9YV9rVdSIQcbYHCgdRBn8nkX0KDU3yjLUT/RC4t
	NAGqrhHW5SZSMrSDgRyhyVjWOKq7AI5KCDJRUoAdiynsdSVV5PDR+nOvzRMLc/uKqQQBdYTjwaF
	yVcVqLVCs+3GwoQlZNinJHpiU6cdOeBp9x5JkYyrX3yTkQ3dZj6F0PhUj3+Q09m+TmdVKl+Jv/4
	r9QH/ZKWdyUZswlpQ0bkVCLbjFxK5g9dYS3bNpS2rpLb+J2SkTZ71JBBmaAfMY3i4G+f28MuP/Z
	v9GNyXsHRbRsxq6kk1TZw1kHGeEq1u7LHJ4I+FspR8Dl4m2ilGoEBCCfuJBRCB5IlDTSUaZ46wT
	cc/ePvLg==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr49978171cf.2.1797412555545;
        Wed, 16 Dec 2026 01:15:55 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr49977771cf.2.1797412555007;
        Wed, 16 Dec 2026 01:15:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eceaa7sm63275166b.58.2026.12.16.01.15.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:15:54 -0800 (PST)
Message-ID: <73b14370-6722-435c-a8d1-70cabfcd27e8@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:15:51 +0100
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
Subject: Re: [PATCH v3] clk: qcom: clk-alpha-pll: Fix the rate of Zonda PLLs
 with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261215-clk-qcom-zonda-signed-alpha-v3-1-3a7c622695ff@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-clk-qcom-zonda-signed-alpha-v3-1-3a7c622695ff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfXxTePT/S2Zi1n
 GQg3hZimQLx1yHOrOsSfODPvszBXZcBhTbZ7OXBYmJz8ZNWCyb/Ktg74ItQQmmg+VHw51sy5d/U
 zlPb43kFIbXv/gF5STrlCz1xRvY4sgi6VKRLYIGzTgg55n8QXp99bz70qaBcUwtkrnaR5HB60XX
 J+9iaBrarNx35dUmPucmzamFoPZnhThwkBMXe79YG+Ri4BBLrEUbZ1GNs3RCeQo2MRwyGYYUfHh
 Z8ScLlxugCugcyONyv7CynFUmYvirP9KLi9i5RQA9LPLKjqKgcSYL+LL/z+jEonmaLT+HJj5pJA
 EhvUVCeGGMlEuhdeUqntjZzpNSi03xQtFTXZ5sxaxLXX6q+SIaTLDTbzhLgX5ytinKcovpbr7Gm
 C6dOWu+br9W2VIPG0izFFxo60aOdtEvHlVPevbjUapeBuGgOOFeSKlsbU+eEGqTLZFUes64OGmH
 gifdc2YEZ75ysbq7OCw==
X-Proofpoint-ORIG-GUID: yMOQpY42wPrTDRTs0jGWKroGWmaMojnj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX+H8WSbogJmUm
 9cgIM+7t5oWisa0dqIbEO+4yXEe1Hs9azHZDLE6Dl/JQOlDZwqmX+b1n3F7xEZcrjRTkJqW4kAp
 k3OgziMpnTEFO3wRKFSOwrPb/J2306M=
X-Proofpoint-GUID: yMOQpY42wPrTDRTs0jGWKroGWmaMojnj
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2256cc cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=b2FJ1yMV58xJQJOgxtUA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160036

On 12/15/26 4:29 PM, Abel Vesa wrote:
> The alpha value of the Zonda and Regera PLLs is a signed fraction.
> clk_zonda_pll_set_rate() accounts for that by programming L one higher
> whenever the alpha value has its MSB set, but both PLL types use
> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> For such a configuration, the rate reported to the clock framework, and
> so to all the children of the PLL, is higher than the actual one by the
> parent rate.
> 
> Add a recalc_rate operation for these PLLs that takes the sign of the
> alpha value into account. Use the alpha width of the PLL to find the
> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> alpha value, which share the Zonda ops.
> 
> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
