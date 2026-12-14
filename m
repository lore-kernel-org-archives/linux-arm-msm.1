Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247115;
	b=YttL8ZOUEn2SI5xjo1ALe18j4m81whfowddO9hllzuyQbk96r2IUfguvKl9+WXvJ46wR
	 txBN4T3OMSpuvL3g7tIlUdsrPD0cjOoK0Bk42/1aZQXDKWz7zdgLccXceEWipfLdkBzw7
	 HqHPGtxOfXsLtUt0ktJmFHVeksTMaRmg+M06AF5G6CY+B1Q4tiuOhzKpChd1/kcczxKlg
	 CibePePlt6EBakSGvlQv4f7T+1SOPOWjqc468KhpkXF8YiwnowigqWswhOYk+d3ZbbsN8
	 aR0BrrmbVRiAOZqzuc/ORqkOITGstok0Y8+yHs1Hl0xKLiFRqPn0bs7aN2s7KhnoRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=;
	b=0Dq7cB2S1Ss3UtXsRZYHm+jDpZ7jxryNWfcLvE2IslnDVFKFI33bMb2mYcKgScAUUIX+
	 VHV0GE5sCfFdSS05LDqR4ZRsZjyKwV9qQpQP4VT45Sdu4YGxvigtY/sc5O0pZGg7EAapY
	 2Xw9Eo+2qlj8WEudp2STnJbvAz8PSzUwAzKtBnEuCisACKzRHSsMvCIWZccS1546NobDj
	 kxJX/9QPoDogCKUiqq/oEOhA7FRZ0asGBhgVCwx+WbMPF/yMEr/Bae52lzp+R+mdz0nkU
	 hxnbQF2Y5lggLKaPwt7U1ABG3ZLM96hK9xRIxV/A4OnokzIhCeQIP7yEN8MCNL1VSRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfMKy6hy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ExOJjy0v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D85560A2638
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D85560A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfMKy6hy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ExOJjy0v
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHPdx3927340
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=; b=WfMKy6hyVhZ3yx72
	7OXyPxDZjCm5235UE5Ihswif8Sxlbjt1XsI4OYfUyZCe40ioNwr5h2Mka7gf3UwL
	PNn0wLvmNL4S8j5EycS2uPkakb1SOLhPL/K9gwmtZ7YPHW03xzG4vp8mgNvVyATb
	Z+vE1YiYoRZSd6Aqa6HrSKvi89EyF79Hmqh8TveNn+DrjX8LcaVXQkqHwiOOJzj8
	/jv5RGCeGJLF4qm1/x830+eA2+7RQPCOO313Q6LVhm7W95Dkkoh2byfo7rSvZDQl
	8tqZg/w9eLrsqFLlhHmbYhuNmm95vF+QbK83KNe1SLKYE+q3RKnlH5szFBYcOSwP
	Ovy96Q==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg81n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:34 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db3623d63cso240523137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247113; x=1797851913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=;
        b=ExOJjy0vU5bcnrihFPLbGuzn/L1F347XMJv1Gyfu4QHlqno23cdvOYatx7OmQc5Dhi
         cNwmrpcelCJ/exqQo6KJ3i5YmqUHz3J7pON8Ej3AbDBrGulGRdh3jLD+7lrjRwmBZill
         X1vmUDwSlERXpPpPpEG/ZdqCRSrFUKUrWiNl4DmhU++METB8tS1XLVFL6E/FShbcduRr
         o+JQ3qWq527O1kbzd8TSg1GO6Gcz6u8MCDNYsMvXKmcZEZupZ7uQxHREDgRNUSz0ovGo
         Ndwtsl+1Al+O6Mb2kjLybPMfSjsW+rGLn+7mS+38Rd1AW9YuoqBr3NFHvBf2fenZF6cD
         Bggg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247113; x=1797851913;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=87jcJKuFqRGRpp51xots2AVeTCV9XelTPvbP36sDst4=;
        b=wNH3GBEoz2R9A00tqcZvAP2K3rD3LUCdBve1adZ7aTBM+uuYY86n9iVD3R8Udn5wCH
         8jUMwHcc/4/ACX7uEbstvbGLF31mSGBIXEhBvR/QN042bOiKV1O3uuXqQc7ak0OOfegq
         cLDlsTYpA7JSQ959+2QHloe4H1k/lHnnI8ZGWW1gsDsL2buCTmXNkKq3724DDE76NHoj
         R8P71O2ukncZe2BhtQskqcc89lo4/PSnH0P5WsinjcaYZ4im82AzOdRiBF7oi48L0plz
         pzwJiezR8XOAiylsn7i3VBeTlcT0u+PdejdIuzCAxjIuhjzzvs5jD2qqwhzKW5YqR+ol
         QOcA==
X-Gm-Message-State: AB4q+uE7lZRmVYZNdYSOZfvk7eMDhztHo5Gi8BBt+c/P93RZ/fg75QyY
	Zh0bTowNpL74+F6RnA0wxGQsjThdJJrVogrMLeR4cp0p8Kik3Zuv/H5nwjugVeBVeeFiDE48six
	7401+Ut/6Gb716JDNQen5ho7vfmQ0RAZeBOuIsC04BJug5I7GWnMuyCi5ojL3JnQpGEqO
X-Gm-Gg: AZFdTZeTZ83WDnuUKp+h6JHvETV0OCEtv40YOchBz90CTx72HoUm0/6e/cMic69zqDx
	Mn+vjcP/HHdgzBBgIXJLpNM8fsJ2fZMdYLGc8dtegYRilCkBErDjLMloBRWyHrRjBTwr1kqveUQ
	e6AwBem+jF893ar3GqakjSqQirpq8bVeNeIJjVg7OvDAYfkY32h2zxNLS+SLr0ZcuJE5Ouu0nri
	yXSfH6ZTfJjU1TdlvRMad22Zx2/JVIH5f5huL1zzqbv9aQtykthV6fRNpDx9wFmTr6D+WOiIbfk
	5temoa7kxByET5n5Af+X27nvIdZSRrho6aMxskVZnhhSCen7tmuA3yMDWw4bDw95ZlC1cI7cRIs
	cQXpYNozqVljfqYksMXJobq1qub7Vd7dcoPvqZ6SRcq2KYb9Xksc9yEOQFFImH0RNzjcp5XaimT
	5qPtQRwSrj
X-Received: by 2002:a05:6102:5cc6:b0:7db:831e:8db5 with SMTP id ada2fe7eead31-7db88f37694mr3231668137.9.1797247113221;
        Mon, 14 Dec 2026 03:18:33 -0800 (PST)
X-Received: by 2002:a05:6102:5cc6:b0:7db:831e:8db5 with SMTP id ada2fe7eead31-7db88f37694mr3231642137.9.1797247112594;
        Mon, 14 Dec 2026 03:18:32 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:31 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dan Carpenter <error27@gmail.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2] spmi: pmic-arb: Fix the driver data used by non-data commands
Date: Mon, 14 Dec 2026 13:18:17 +0200
Message-ID: <179724681407.601956.6177418050728433981.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210-spmi-pmic-arb-cmd-drvdata-v2-1-5aacb99d9713@oss.qualcomm.com>
References: <20261210-spmi-pmic-arb-cmd-drvdata-v2-1-5aacb99d9713@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: rDedFex85BcJeHY9hc_Pen0e1SNUwSvz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX0Q/+XbyYeDWJ
 ZTQaog0mq/6wkU/mDt3Ka8e75GW3OdGQPnM00Ktfx/tKKKIS+SKAbCEr+ql1S6hgb4cV6fpWd+P
 avvLABdwBQLDSGbQy9aoRL+NctUd5fX+MRq116ydc4aurizqE8tO83WQyNDgzR7UPD45EK6D/bj
 b2Ml9xopJaUAf/OlckK9yRlGQ/zoSEEwEl/LR+535m/Wampmodk9Dqzaopv8f3bYr4337HuDnYw
 cbqVVkiGS7E6RKO5uvkNEDSB48J0zYaJdwAO9zgeu5rW6GtLW6f/K4Btd3PWgRhn+IZU9uJBUba
 jRnMtj4uUt1+TiY/DvZRAw6cjIGJxdPw0azK62XQWIPmSKJPUr12ZfMJFU35ZXzAMnhFIdota1U
 HGCY+q4Sg0Zl8zyZtLif9vaCrfl7q1eLOcXwfHb/3TcZIELQsNZ+EHbIsXoQzDXmKPUUyvcwBQk
 sy+ad/AFb4RHy0GOzNQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fd08a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=iIjFcUpxeKKIKpRhZhQA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: rDedFex85BcJeHY9hc_Pen0e1SNUwSvz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXxI4JThrPr6rr
 WB6smzmNDXFi2rNbW/2xoDRa59rd0tKEpyCP7+OcZ16n2cVugVbVznO0QLMRpcryyHHVf3E8X66
 IEdeodLbgknc6NOcyVpOS5qZ3KRHNBQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044


On Thu, 10 Dec 2026 15:07:36 +0200, Abel Vesa wrote:
> Since commit 02922ccbb330 ("spmi: pmic-arb: Register controller for bus
> instead of arbiter"), the driver data of each SPMI controller is a
> struct spmi_pmic_arb_bus, which points to the arbiter. pmic_arb_cmd()
> was not converted along with the other controller callbacks and still
> takes the driver data for the arbiter itself, so a non-data command
> reads ver_ops from the wrong structure and calls through a bogus
> pointer.
> 
> [...]

Applied, thanks!

[1/1] spmi: pmic-arb: Fix the driver data used by non-data commands
      commit: f54909131762cf1ba95b595c99654bd9da75d165

Best regards,
-- 

Abel

