Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342496;
	b=VkLPFw0AIoI1/GFaudr6ZG/EI2kwoQyiXnF2V48HceCm6gD7KSPS6g38RvLGWks1brQm
	 zr9zIR8sBwCciFE3WyB2a4hTcIFh5EyHX9+T/AcP1hVl8y1iphksipERoN2yRCiHieCt/
	 ibwWpcTLjEKtyfQk7pNfixBF4+FZ3AjhtOqYdMVF2YCeACSV5BPXFb7R6pGnrLfCRidta
	 LgoBtzSkdX+xj7ba+fgG0HdahunVay1cnE3Ku0hYenTlA64+Ebu7nbpwCIgKW19UgR84h
	 0rGfBaVQnJnsD9UoTp3+GknOgt6dGDMwKx8p35qj23kXd9X/8ydZoLfUe8dPQ25t14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2OBEZkPuNM64UOSvSYxoKix/v5QWVoGuFG4qFIUNBAg=;
	b=vk2EDnw+yuNUAp4SWlBSbFCtoItDTsC6axTuIo6Dl663qxdokOt/8EvSOQB2UMG5KFt6
	 tEILEqryrOUVg7sI/VUffsAkyrG5A2N1l/6S+QJ4ypiaHDW7wnf7o5794/shJMPSObYGQ
	 9MDTCLcRNV0QriLrVcwKoYoZ7CLhtNeOEuMMC12SGp/zc9liiY+ciAvx2XqvBC3iPAZ1i
	 1C1v3ChCMXYXvdjO9AKgf0gdtiPoxBKDllrnAmphhHTH6O+Atd6WDnCosRPuG+CSzsiWK
	 CMpCM437KMhfDUuElbFMwzN2Ic2TNMKkPvP1EMs3MfUK3fdfbalHJX3343zKS/SUSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mmhy4wwt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ADpELDJL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F8F606A329
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F8F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mmhy4wwt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ADpELDJL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD19RC1238311
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:48:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OBEZkPuNM64UOSvSYxoKix/v5QWVoGuFG4qFIUNBAg=; b=Mmhy4wwtvxNXinfj
	teTjarF25jIbBSvnF2yziDtmKn7mIx//TXe8UU1KqZN/BCr94497wQD01iSx4Cqk
	YjFg+9LF5K7HM6iJY23eNfuPaDrf9ZPdGN26EBe3f886JVeMfHH+57SAbboJoySc
	E+itQ90C+o4KpGXpR7GSREv9t41DmbE3Fmg3tCqVzCsaJTj5p+HRgfR2Kqs+mKeZ
	aBgkUIjHX5FTwFRD7ImOxeZDyQqj47vZgpakBXtv3s3eKPU+ZEbPy3U9Nf1nnpQD
	NOxowbLiZrUv6A4fuct3YSIUhTzgL/V1qRUbIWsvvB3H+aI9QlP+dEWINewmdr8F
	zdQGSQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj6pv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:48:14 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1507521cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342494; x=1797947294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OBEZkPuNM64UOSvSYxoKix/v5QWVoGuFG4qFIUNBAg=;
        b=ADpELDJLp5kY6y+9Fps1kdEwnBEQ4F8tLeZ0o7zFGgq5jOIwCLHt62CQlzmTnVlqBC
         E9NKLLvB9uMm6/GSMAwm5ZgEiPwDDuPZxo8IIAuoodwmf7TRUrfy285F8unh3d/PwAXT
         Mie+fP5nHjcwyZnWConzZe5IFDlA8SWjPKzoPzSD+gKWOyhHafBkv0v4yB/aHAvdZBVR
         V7mvcA8eX3qTXjQqtceD6YJOWOdHOJEYLQJ788M1jZOkM9A8LOrGZOm9etAZsmEwP2wR
         Ij6aNIxJYr1Usoiwygd2vtJ0uYOziPmhaSzusx4FXI1PtveDcxAUe5cLRok1nsty4IiJ
         Xyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342494; x=1797947294;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OBEZkPuNM64UOSvSYxoKix/v5QWVoGuFG4qFIUNBAg=;
        b=1llEAqf7YZLNC7qYrIxMOO8tNOqPPY43bWPw9Xu0ZFFUOfopK3blPoDE/yvV21VU5G
         PdBM2JkR1UWH+L8a4eQxx7kcXFW/zw4VoXKrB/nSzBAubXFyHsh+bHdwR26snRrNj1F2
         iIXd9TCp9tM+rYC2EOT4J2mmpB2oD9qjzHp96oc8kXhs3bjQV2NWLoEokZwoMGQpMtZo
         EJM21vmu697j6fUR3fIVB28MIwaKSvEUmS5VQIReD5Y++0uo3m+nD9rck16yjG4SC8RS
         AVSKmNm8sV09XNZo1tNjrHxzEIsCgwTog5IrlhLY4SSE2NocncsL1Sq9gkZyfNQM/1UQ
         aYIg==
X-Forwarded-Encrypted: i=1; AL+hErFchoRMAnxqB9/QEFNoimnsM1wDuQ+gXHaJgf4LCf2bEBXpdJe/BqoufKwbqIIs6RoSakSBcnY1dOBMomY0@vger.kernel.org
X-Gm-Message-State: AB4q+uEDViyOVNVT/qAba8BMqB+cbErGINghrPJWl7s3gnLQbyA8yEBU
	VPWedpTHJvtV0Lr9vwJysuw2BKbSivd+k5zjkzF16sviNj1tyTqE2466ZZ63Jv8Na6OLirFo4aN
	0zRf+qJYuZzFAauHOs1HXC7ntc8KRbCdPWDCkL4Xkji5pnGXMJY5iyz8WqHgb0I1vNdmy
X-Gm-Gg: AZFdTZddE7BP5Uw/QXakatJV9HzqOSaXGfcKcq4Aq/lgSkPqD84Fc8rX8K2awq7FR14
	S2BIirvylzxm3S6EOUbT0dnIIVSzI9Iokbru7FAS0mde888suT3Vn7kqvx2AuzqXwLohgV4+/r6
	sd26mPfneiMdPD1/PL8iDu/U1mI1kol17v+0PYyO8mgMyIM+nBPj38g2vYm5S54Xw8SNPA9zRAJ
	NTOFnF7c0R5AEACLyGHDoketdReQ2fefOpqLSHGJIDGieU5iMlO0E6Bp3bEl9UheXagqhm5/Qgo
	OsYVtjM9/ABmwI1r59MUjxdLg7FHk5wHNLSIzWGBgsCNyuav9Gq/vvoa6NNY9S2leFALG36OdRy
	6JeBypd6NKa+RLX3S4xlSfTF0Z50+HV7vuTht9HMWf1KlSC/PNYbsSldi3VGUOMVkcbzbWxs=
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr47301701cf.5.1797342493933;
        Tue, 15 Dec 2026 05:48:13 -0800 (PST)
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr47300791cf.5.1797342493211;
        Tue, 15 Dec 2026 05:48:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f8989sm63006666b.14.2026.12.15.05.48.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:48:12 -0800 (PST)
Message-ID: <34edc425-c763-4a1c-85e6-249245991550@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:48:10 +0100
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
Subject: Re: [PATCH v2 2/4] usb: typec: qcom-pmic-typec: pdphy: send Hard
 Reset as Hard Reset
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
 <cc2eb0c8ead0dfcdc0738d05f618fa4cf3375b7c.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <cc2eb0c8ead0dfcdc0738d05f618fa4cf3375b7c.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: E05GMy_H6yZfj2PhGOKFDS_-iYBkza7v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfXxcFEWFNUlXmQ
 5AXdjXsbYcGf/oOAAl8ag/FMNEajsOOAktChREuhW9ilep86JCoWRvkYrLE/R6xuAl4jFr3zhi/
 ub//vJu7mxhwimBPdW53XiZ4bArpZ1bg8UbqqCv5gn3UMVVhV2RwCoy8bMlkSP9js1JQRCxj9xP
 7tfVEBhhXtPkb9VVWCXJGWqqcSfmyJLv+XeWl26ajLXkG7bUVeCJ8O5VvHJJBUFt+Bg3rPPXWdX
 2zVWpZqyps13augKQjndGY+QOwdiafPJs0+GaIGDmp/NUO+6uA7LQ6RLEmZXs6C0P0nD3rkgbuY
 nIjKAb1H9vrykIZ7ZjKUlA6tYgrz+xGPXs4o/pGSEQjHCN8jEA3w8PNcaSDd6O3bVxj48D0AONt
 xvUkKIdqLSHcI5Ib+CHo/DYLWQuvDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfXyClGwBy9i1PM
 3ZyAQOg2JPgKHdJQbN47rk+IpGGpORwqa4fP02xkWJnDVVTMGqEpUpwdz4HYdbZWthmnljEbVlv
 HbHK1SohQ+hJ1EPbqDLI8EvJifclwAg=
X-Proofpoint-ORIG-GUID: E05GMy_H6yZfj2PhGOKFDS_-iYBkza7v
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b21451e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=I0SyjkyEs4GFvjZwbNgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150054

On 12/12/26 12:19 PM, Vladislav Poplavskiy wrote:
> qcom_pmic_typec_pdphy_pd_transmit_signal() selects frame type 1 for both
> TCPC_TX_HARD_RESET and TCPC_TX_CABLE_RESET. Frame type 1 is Cable Reset
> (TX_CONTROL_FRAME_TYPE_CABLE_RESET, defined but unused); Hard Reset is
> frame type 0, which is also what the downstream qpnp-pdphy driver sends.
> 
> Every Hard Reset therefore went out as a Cable Reset, which a source
> ignores: when SinkWaitCapTimer expired, the sink sent two "Hard Resets",
> gave up on PD and stayed at 5V. With an Apple 30W adapter on a Xiaomi
> Pad 6 (PM8150B) the adapter never cycled VBUS before this change (no
> vbus-change interrupt) and does after it.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---
>  drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 435e076..35c30b2 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> @@ -199,8 +199,9 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
>  	else
>  		val |= TX_CONTROL_RETRY_COUNT(3);
>  
> -	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
> -		val |= TX_CONTROL_FRAME_TYPE(1);
> +	/* Hard Reset is frame type 0 */

Let's drop this comment

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

> +	if (type == TCPC_TX_CABLE_RESET)
> +		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
>  
>  	ret = regmap_write(pmic_typec_pdphy->regmap,
>  			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);
