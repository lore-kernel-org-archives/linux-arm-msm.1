Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810897;
	b=4S/FUi6ELK1fyHWqMWMt5Fh76beOhs1pOFOuJomx3zEwy8I/p3pRc/62JFd1PGaTzHC2
	 yAagrzlcC4xW9k92ARg3gs4yZRo91idgnAt/61oeDfI6WIY6SRxVZVSo0EJU/iZ+scm07
	 h4JjRBU9IUqsxZbaXBuL7v0Kpgb6p5zQHNS1NXm3Wf4B3qj3FhDoKpMTZlnZEm4n4mjp/
	 kYtDJrpzvszy0WtJwYBN833gtVZgYob5NjeT0/Gt4AZ+rcu7U+D2YRlLwZ5H0+q/v/wml
	 M7S6H0emnKbLH2aa9eyY3N+w1J5srmq/Byyf1paaRxYETwOdhYlRmfvl/gmN6PVM+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=;
	b=Cb0sbhjUTzXiAz9nNMNGD+jcuieO0tgpJ9Di14Zpth11XjF8Bj36iTBybsJ3lHywF20r
	 USQWElMVIOusgwtaJYshW2CVBjVIGV0buT/dSCMKY7noN7kA6pY9sEbBfS8QSLea/7sw0
	 dHg6Q7dMNf+fR3zT3nNm81SEF6G+7t2tc5OlnH10p22Aiqrj/josjGc8/ECmwONkQ1Z0Z
	 qTgOfB4ruYxuFXILy2rVQcga3mYff7HG/yCi/FbpNyuRkkhNM2C7X2LFKjLx70F+m+g0w
	 HvGGVMNAnP3ydDCjf8BfCtNV0OX34TlKhf9AQUyy4pKJmGNwZWFIEg3zJFDG2hM+C+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GwJNICF0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD7WTJ46;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1FB606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GwJNICF0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD7WTJ46
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a15F1929196
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:08:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=; b=GwJNICF0KPdAgthw
	fGZBirpClfhh7R7f3fykczxCs8Zntd96u21sK2AigikKy27RIX2hqRkKXEuhB79Y
	+HCcKUf3rWhh9vp0aLyOoznGUls0jeVp6xP7ncl7CfGpPMgD4UvW7nHnGx0MS9xc
	tXwX+NUubJZlDJQIZQM/QcvVtDQS5lVxG8VtQRYTXPT8DCHj1ygN5GrQey+49Fv3
	a7FU06dfIuxX4xq///mdYH0LWsMrH7itb+epr4FDLSQeO+noOrcO5tulmwKmhxkc
	2wl8Btiez/ALhI73GXg3zpVLGhTuxr9397Do283EnL6Ouag6SrzRq/gWosPCNheL
	JeLWew==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgqfe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:08:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc6fc65ebso1473201cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810895; x=1797415695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=;
        b=ZD7WTJ465s4WIZOHOzaa+pS7mhEDHE7s8fGQLzrGfNBJ7ee1TFpJXxhMClBmrXbm9e
         xr66f2IAWVA3JF09VoCsqk/HYXplrepFR4yRMsnS1evnW78brV5yNGpUYERj8yWuS2cr
         VV+uV0KqKI8f3SeDwT5ekub4x/DLiN4aNdlZB/T6G4nMNxZgO6vlG71JpCiJBF916d/x
         vnac6iUVH9k2/j4ibeetyvYPC9yYfzAvGdhBGU1mJfT5Dqzh9GxaAC87in+sls6v34C6
         ZybvYlj8mPPKReji7Mb6l/LakOtWwkG8K0wN49U6zPeSc+9VGqRS41zkKKP5ayUu+SrK
         1W8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810895; x=1797415695;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=;
        b=MrA7ZjrwNhbs8BTDhDQmi8pHjBMyn35VdbYXZULBDlv3u24wPVKFqOdxlKta6wDMhQ
         H7zzj/5O/r3wIlDRHtTNFFeh9+qgdyGW9viJgAspN2fvxPTOOcZpol++7ACrTSXqRBnl
         gvUabFEvrA1slpp7nsitpPg+GdAFxk0jpwnzf4JMsM9x5vtEUQw0ZbpFg5X++i86DaIH
         oiFPgsMdUV4wD8T/zU9g+DzOJSsRlpkdzD2NtSMtQlF4gWJv/4cAcz5KH/rnn6jLlY+X
         S1EPmQ017MWzQYqVuapIYQKKcF+eR87lmXi4q0aimB1HMJ6M3zR3LQxJwLfZ4VcWvHPA
         X4kA==
X-Gm-Message-State: APuU4Z/Wfup54knouDJOvVgkSrgUNZJBmQaQpedMV3MrXeuSQILztQL5
	U2W2YTe0eVTZSFwKV8nUOFvtxqDaZpg+9+vJyymRC6IuFJgBgRDJM2HOzWIFGB6s2JqTJpliBNp
	Lne14iNdteegNG5biL2kl5NMYzOR/Wboid/crGqbuNzkDsEyCol/2/KtGbu+JsoVHnlQAL0dDNB
	qo
X-Gm-Gg: AZFdTZcRGcRWRZ6ZP8WG7JBbwjvDdkO/e3iUgiUZEXPOcztQXmcssWHRJdtlmml+TN3
	LePJvIDjjnopCmJcgYNmMgAMJ3wQ/p87vBAMq1lTC8x+2Cg59IKEW9gwIbkrjbVaV4rnty5KxVL
	qDC/X+gLn6FXqPhVG7GKcjfLF2folUY0SjEZ8Jtg7ysZLhb1h5B0GuFwexoB0p+4QUYq2b7V8qg
	CIoOhYo9HTG5h1IQZxPt3bjKlX9SPLIzswb3kCp0oGotlpk4G2ndqMxFV6bGF5JuBHsItQNwnoF
	fAcpIcxLXcWWrHY3PVLSg0twS7+vIxQ3j44P/ac1MCSh1y0OMM10PTNWCUKUAmnihUZ3F/B/GaO
	vQzj0yvvm8e8kXHzyZaSmYwY2PWcVhkpgBaLMrkFpXJal3yR9PZiJqUHBWAQpTfDW7Nhdkw==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr9107691cf.3.1796810895068;
        Wed, 09 Dec 2026 02:08:15 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr9107381cf.3.1796810894588;
        Wed, 09 Dec 2026 02:08:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9863bsm64329666b.82.2026.12.09.02.08.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:08:13 -0800 (PST)
Message-ID: <b385fb1a-b94f-40ce-99c2-9d2607014555@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:08:11 +0100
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
Subject: Re: [PATCH v3 1/2] usb: misc: qcom_eud: clear the enabled state on
 disable
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261124-qcm2290-eud-v3-0-4f31aef8c1c3@oss.qualcomm.com>
 <20261124-qcm2290-eud-v3-1-4f31aef8c1c3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-qcm2290-eud-v3-1-4f31aef8c1c3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: DgsugD1QSGrcXCJeZe4_gGtMtjlL-dUo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfXzA3hZfkl7zrV
 Rpwi3v8L6L7WasMGvUUykWou9TFZiwEJiyJmwqe2WtWR20uy16obJIfp+EOKlsWatbfto42KEX9
 EDqi1lvTc0LuYKAolYJgR37UKlnCLk8pTQ2ueyjijibhWLUNr/s72m8zHFvOFU/BWwHVng8+35H
 XaZ8S8fWkfAgGSPP2PkCtLAeOEmqu5qrj/a7VQxcqICYRYVKr94rceygvVbHxnYZ1WMCRhERhGs
 VLafun+L103bc7CmREhanB3cl7/v2BA3SFcio3GcF0m6HHcQ+CqNtfAs4zeSuYeMG5EsiDV0lKB
 LPOSeHYPnzYqHs/PSFRpTb2bmAjW0LtZzKgMsPUgrWClfm7RvIaxZRzs0MeZJsIc8JzYixUl4Wx
 9mvo/0Sp03e0KhwXcSwdkCW3r/LyF1ZlDB7m7O8EejLoPJQPACVsYBmvPCMxOCZtIeIyWdEXZ9U
 aphd1rxxIeaBUKltYlA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b192890 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=-E-to5Ux1U2JvTKcIZgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: DgsugD1QSGrcXCJeZe4_gGtMtjlL-dUo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX3rKvzZqwKddr
 dpPAaN4LG42gKI4p5AOTjBGzAAUxx2AAkLyTeJyUeTXZjGowf/i2Svpj7iB1lwllHIbwaeydlSG
 eUDNSY4e0ND+Sra8dJTcfVWhu4WResc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090037

On 11/24/26 6:46 PM, Igor Opaniuk wrote:
> enable_store() sets chip->enabled when the EUD is enabled but never
> clears it. After a disable the "enable" attribute keeps reading 1, and
> eud_remove() disables the EUD once more.
> 
> Clear it when disable_eud() succeeds.
> 
> Fixes: 9a1bf58ccd44 ("usb: misc: eud: Add driver support for Embedded USB Debugger(EUD)")
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
