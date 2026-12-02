Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222007;
	b=Whl4YZJoQWHqi3kqMAlxbUvtjRhbPZWO6i41jW5mVondJaFv42qlNoqckikvjhwc7Flx
	 FteJyg+P6QLhZNP8v9AQzZvHsxgsczKsnc1Fb7wOgfehH2fKK/yDC12lv0q1y3UMLEroa
	 DmoBdB0I2ofs0l52PFhhzKgB/dB7fbf2UU4VcX/wMhzBTK6ruNdmq7km8MzAtTWdiC81Q
	 6M2do2GciFelaIYkTotkZsrRVrZbrcnvAIQBzxgJafvlQQHzvBZXaGv7vKczX3RDYgAi6
	 VIpeIawyA+d6LIS2iS54X1fRIrwhtQilI+voEDi5S2hV13/lwcoPIqOYPsCpOE1VzCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z730F/lLgdPOEWBAWfQUz8qtEzEjKCH+cI7HG6uL7Rk=;
	b=bn0jV5m81CfO4dgJM2IxeybZzXvtXzVCEZThsv4p8rVsymJFvUj99gkp1RlnwQBQd51M
	 nb5H6sbVynVSwJD6LBm83/I+5D1ms1bIA8GO7ZjsgMNQSUlzMI+8OBWor7E7y/cUtM4Fd
	 WalFCk2TWVdP1F0UAYqBZk9tOzPJl7+W0mjskXfmos4pYb/6DfNGL1Q6LoVn1lLBzzzsy
	 BPZI1O2kRJ4+2aJkjphVdXLg+ZuSO2as2Jtku+542UehoJhvOlfQ4G2omGwpCbiJtAZq8
	 B3RGDGQh9laq8yXl1iIuC0eqLgSRehgG+Di51ZeKQy3T/eolwMbMRwYnaSZDA58Tocg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ctn/ACpT";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZRy1BjqN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2ED5606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2ED5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ctn/ACpT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZRy1BjqN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQHCL3414016
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:33:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z730F/lLgdPOEWBAWfQUz8qtEzEjKCH+cI7HG6uL7Rk=; b=ctn/ACpTHrqVR3ii
	1kki8t+nhM81w8rmc9C0U8Wxbe7ACQZ1nKLaXzsH8JGBG38Cs2zBQ/1dOPeoPqeW
	+I0yHtvNhdkUKNYV/EccEqiP0jyp8n40i054c3yDPFYQIzS16s1GUbomJmIqVWd0
	Z4Abhbb5Tml3hs+l1XLK7D/+cF5w0i1Mv0SJcGMyK3lvCd+860w04VijegT2/6cW
	bgSwbq4+dMcZi0I2JiXwUYJfYUheyeh1uZ6znMcv0l0K+pm8DembzMH3ezOqKT0i
	74EqjbIVzGiHOrDKKf6k9PlBtx/KB2EJApHWyGLmg6guHpE5M7RjNsO8dY9ykI62
	i9CGVg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9eg9t1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:33:25 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ecdc7807f4so541902e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222004; x=1796826804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z730F/lLgdPOEWBAWfQUz8qtEzEjKCH+cI7HG6uL7Rk=;
        b=ZRy1BjqNsJbYbDjPuxq9+b0HB/AVomE5Eoes1X3TnHfyfx2rDytbcbamx7Yjxp1hkM
         QXv+JYGtQyVHR6Bd6eDjkjOzEk4Sti6ZSmRYGuiVRc8oDwDTr8d7PlmoZ15NpdCb+sPl
         eES1x5UN3j1A94ueriBb6lM2lTPaPTUkpWnuRkHFigjmBtNqrEFHm9kTpM+W9xnsWPUA
         75jARK7hU1Ck56q2ozfUuE0EtUm4PE1wqR3NkirnuLOC8t5iVmCJMreSnymsLhP4VG2q
         3e1NuO38iXeScJaam3hpIiWbPVc5JNACLulgRehkUMH7XFATjQHUipReUA9EeL6pswKO
         GarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222004; x=1796826804;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z730F/lLgdPOEWBAWfQUz8qtEzEjKCH+cI7HG6uL7Rk=;
        b=AH1wQ8UhBoOe/mvOlXTj4VX8ZSjQ2nEqd/hp7ebEyPt/x1el1Odc2Njo8R1zDgvARo
         FFbQX3v9J2wr8aWuSiGbDYcfw6nf+IJ93ztI9sV7Fpa6SCaagi/o30PgrFFmZnuvA7Zl
         HYV5Ayp3kPjDFjI81Xv6Y31yN5Cmi+uRNo4XVAbnRHawSi6OEVc+oag+Fh5WhCQVc8y9
         c5wK1G6MtMDC2nrrPNF2x7eYdCLCkmKXwc13aN4GIMOQRBtNq7MrnCCmp721O6SZ8Br6
         uCY3OpvoTU4TIEW0t4YyHFub3WkqoQnOl4FxqowB0FqyPuUY0/cEl5FMTpKcN+jUwuvX
         doTA==
X-Gm-Message-State: APuU4Z9ylzGJWjcLJQKzM7aqpKhsFoTAlD5jE/DhaZbKq28WHW9PEUxh
	t7gBliOxzPYqChxzDgYcXk/NmTDWeSNq+5QNh7lwd/0wJDr6meA2DwnE/AFETbXdwkeWgumjWd0
	gAjZOofajixRlRtI3DZ9TKnMk9AQBPFcQXDK3E3Gg+WbtlcvZECOMxG5izmVEaW3W6aai3xKBTU
	9j
X-Gm-Gg: AZFdTZejCQX7EelsuYTWAufByTj3kg58uYWJZwLI33sEVJ8wIuAoOrrMoQVypqOuRYF
	Flgd3wdRu2oX3BViA5LT3V5BDPrX8VGy0t9tdM1Bx3w0vLjb6ETkYbvErszm0LSWlY20G4MuRVN
	nBZ8HdeTwQTnJQXYWMtyk3fPPsQ78vm0YSG7slK6MGVXzKJuYxjj1CuUQcGyoFPMiowxcr2Ls1g
	1w8oeNqHHlQqZQJ97ND4YGwT0wApxIuM+xfoLs/y8UPs+RytfSmr48ELGEithIvaTuUL8xHGi+c
	hSMKIpR/wETkuMyrPon71NwYIFfh1Rxv1RaWgWhHRQ42j2v4I6KQpdY5UansnqPdDvpPM3XFI4H
	WMoZKl+JWF0jVhese61LdRgmCb5rb0h6iX+JtNdGa4/lL0YpSZ04iOeAsNEB73yUUKpxe9Q==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr29228696e0c.1.1796222004519;
        Wed, 02 Dec 2026 06:33:24 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr29228628e0c.1.1796222004097;
        Wed, 02 Dec 2026 06:33:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37108c8esm16711846a12.31.2026.12.02.06.33.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:33:23 -0800 (PST)
Message-ID: <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:33:20 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com
References: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NyBTYWx0ZWRfX1cLzLIZjVZ11
 nLBr38/UOE0wn4NAIn6/aGO36uQW/U5zGEV3GKlcKPr9J1TnMALIiOjKMEBT+L58LXTPbQyCV7e
 cfAJLIeF2U5J63JX1c2bhk4hp4nL/9M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NyBTYWx0ZWRfX4gbKbaMWbrSn
 IAOQUEtgm2N0IaOtArp8xk99nx4L38pNNSeRSijHqjSVOw9rhp3wCr5FGssqj+aU3H8mFJ4KV2P
 nEeQZnOIMU2abHWjbZrm1mT8O3BdHRCZ3uVz1fPdVQGSdZqHLjHNpl8/pPiYBqOCuyhB8lL8+EA
 q8/+cqn8fW/jOFwobebSNQ9VfR4ibk6Y3DocAvq1qBK/Vy8P8WMsFHyDwBtwJPfbeTexEZwu4GR
 hT/DE+7qb5LMqxsZLiFVDjdzQyQHg6C8obiq0tbvZesMzfS3r9jlb6CFSs5MkaGlQ8Dlge2m3HC
 3wqukl8q7SfIv4KvUndbOMKgNkTJlezhyi73N5hSP6Smc9BDxAlbZysvOYd2Y2FzvW+qb7rmGTO
 leV0TfNGUzk353FIZhaGQeyIitN/H8PSvBjNn65DDNMMAdPS8vckRTV89PuZPZmc/EqStAVSB24
 UDH2lPAFmque16bS3hA==
X-Proofpoint-GUID: QwhJErRutNjqu4f7RSKlMJNxxf1R_Ez8
X-Proofpoint-ORIG-GUID: QwhJErRutNjqu4f7RSKlMJNxxf1R_Ez8
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b102c35 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=dkJRisfzClMIM8_DeaUA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020057

On 11/30/26 3:11 PM, Pradeep P V K wrote:
> Mahua reuses the Glymur UFS configuration without any changes.
> Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
> glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
> platforms. Also update the UFS PHY handle for the symbol clocks in
> the GCC node.
> 
> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
> ---

[...]

> +&ufs_mem_hc {
> +	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
> +
> +	vcc-supply = <&vreg_l17b0>;
> +	vcc-max-microamp = <1200000>;
> +	vccq-supply = <&vreg_l12b0>;
> +	vccq-max-microamp = <1200000>;
> +
> +	status = "okay";
> +};
> +
> +&ufs_mem_phy {
> +	vdda-phy-supply = <&vreg_l1c1>;
> +	vdda-pll-supply = <&vreg_l4f1>;

Please move the supply assignments to glymur-cob.dtsi (I think the
microamp values belong there too)

Konrad
