Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435930;
	b=AS8Z5Nl4lxPsbcVo0V5Jk7GucdsIT11GF4q+XgkxeNrv/idni+B6dvb230mYrPuzoMWg
	 q3CxilAXCrkEHhkslkkxQsG7cCNcUJ4npxHL7GYRb5olsj76hg48lxqAHs8plRhAVU8PF
	 eEPuLTp8IWiYp1X6eYYECbLDkwM4w/UYxNeCCN607yMV9G31HNt+3GTH32s1zKItTLBEG
	 TW7YGFg/mdj8LFL9rxX1LhcNTTEKipJo8HqiPjBcgs+dH1PP0Skejvw662heUFaMb7Vq4
	 zE04a7pVL9LByjfFfcaJe66Xvibag6KuqxNzLh1dQ3yBpSlEK9CbOPNUelGdDhu1O7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
	b=5eTWv+CyatFGXEzkDAJWWLuEtoYnIT1Peu2SoMHxQyc0NCq/kVJZYe20u/MgMHJXz//3
	 zrDf0aaUq3nyMlb7qZnWDBTfKeFUX93ZUpLynLyhS2GIyk2c2ULZ4nBLU2W4daB0ljuGa
	 Mf2PHq0VrHdB1ZFk0QCp4thSYXYDbuq5PukmtCBTvuwQsltV3ZwoFBUXWDQH3c8JvwG5j
	 /Xj+Nb17l8TrZ06t14IU7xhxhBoU6QgP9WaIlSlsnRVLa0VNCWYWCuk1vp5TQFSZtP7Ol
	 StZdzlBqAIGGkLiFP996P1WqxZmN1X+s6/Bwdw3JFmTk/50zWABLUuFLXYgMlCieQOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePbfuX0J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxmkRPHc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB19606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB19606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePbfuX0J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxmkRPHc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbE6w3506339
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:45:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=; b=ePbfuX0JICemw5o7
	TCyWGSDBgQXcl8KfQW2S9gttLDLFs8P5nfuBDLwvjfeCsDySOCrxFdIonLdZH/8A
	jYK4v/lTk1vzlOKl9kbRutz0SA2i5MWN+UpDmAmUGOfx+dgHqhr33Zilpy/GSsTH
	QN4bkiRJxXA/L/YxDby8DeSsccLK4YuClVFlkSsgX1ddz6a0Gh6pklOPB4XFSZZd
	N19TVDj2iD7bA9gPt+HV1+3cWIejy39lulz+wBfeJsIv1ZZJU4CJhLv6GUD2WOmm
	iVGXeAuyChPtkyDgHZVG18P/pQ5e/4LbrZd5zZz1WWhqHzwYtZ2YH/NF23P6qFwV
	VSKViQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7uq0t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:45:28 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso4898451cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435928; x=1798040728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
        b=ZxmkRPHc+IGyX4enGVhvG9T4sH1iAJM7WwAynx1qPRR77zmSOuGCpFDBUSCYacojF/
         IZiDLEEnwN4ON9EoflC3488aqlMAWDVVosz1On4PjGIr84N8LzXwdwWndDb+aldY3LHL
         3Mu7ZNNe5JSpNTkbUQDb5rwKqzv37P+enPww7je7iLaaRAo9zaoYvc0crz3oIOdoU2nd
         EpACdqDhL7kmOaq9rEmxUTvW/Gaj5c5piPyL+KSyAmQ9NK3neDOuQchG83EkoUGLzLst
         tkAOsrirnh0QsUFy3V3U2NhB4Vx/xVjEefMIGJoIqGJpmbzpy17hPr8k2RoqRj8fwgyM
         Jf3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435928; x=1798040728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
        b=jjd3gdlVTlGThGZNPO6DafEf6UuzdBk2syt7+Ab3+couDaN4q+aXT91yiWLzt0KIVg
         Gu0SnrMl5wzC6WNqwH+13TklJrLkL7VIqguyR/MT14e62ouW5PmhdaJdRNEsyWM68sJr
         DlgLxZv6n4Nwd7D+5kzq54I7Nu0kF/Ayy90skj4nidAcFsJSB/1t2C8o96WqSYk3B2TL
         VqAuceRh1ClAGf34TmeE6fbedlrVtzOvroEhqHJWEMBHMkGsShtv944kQzijUbjQ538D
         r/8/tSUNs8WBB2gQJ3KHtGCvMNU/sBe6omYl+EeJdvel/KUG/pGMePTMlwSDg+HoVXWO
         grTg==
X-Gm-Message-State: AB4q+uHJMKlL8wChg5KsNOdqjo9205nB6nMW19gwhSeqefEzipwmayCZ
	SJn0x2rVPxd5e31Vr8gnGkYIVIhk8bFYPVEjbLiVyxdV79aItEqm1go3tofkv4phkNStEJAcszR
	OC3MYdj5CQcoESuEYa5pZpdk/ZAmrnWHMH3KvxSm/xu+fkcCBnrfWUsNckREsQCFzY6+0
X-Gm-Gg: AZFdTZcCuTckLRGFPLnwzxRssBmC8yiSlB2rFgX//M2GeEcrTNhsz3wIR7AxE+hVvbA
	0w/wIqptZvydCA1Eo+jBPiBlnya3CQfnvK3yP488EKnPYRKq5uGSbu/KcH5zJuZv1nJaBom0f/T
	4cavWU78fML5okOMeAnJlg3vPBWJo74WMVHgyzCl+aBEVn+klr+OC8+mOxAgfP+cOu+Oajar5BZ
	ZqOKG4+UpRvLw5X9ZpaCM5JFWDpdwcwTtXmgkz9nFQo+/RGRfsJsnqYCbVCFOZTFO0ts70px4VY
	yMf1kF4rBvII6FQ1pvBwVqgLPFg9kVimHyJJ4ZtDiizpZdt9/cd+Fcd1wVxwMD3O+wrcn/T4YI6
	GQhavIjrukAI6VvMWAVJi/Ahl3m6yGsSn7AgZAPWvkaveBSga54cMLrHCGb3nUAzQZcMDD0cAeT
	KIATfTUw==
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr54342421cf.4.1797435927864;
        Wed, 16 Dec 2026 07:45:27 -0800 (PST)
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr54341621cf.4.1797435927285;
        Wed, 16 Dec 2026 07:45:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3da2sm90606766b.66.2026.12.16.07.45.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:45:26 -0800 (PST)
Message-ID: <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:45:23 +0100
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
Subject: Re: [PATCH 2/2] remoteproc: qcom: support named secondary GLink edge
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
 <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX2lcHyXqmITy6
 szbUZER+qCEA8vD07JxnV2zfAnqIr5r5284AJXyh4pgrYNUVxNKvLqkl7FyOKzdYDVDRmMzx533
 UhqiKOBbt/l1DtLG+BH3g8uVFx926A5CiwT2Ltkyk+pKuG1Uhl602zpRKWVySQThafx7qG+YlbS
 yq3gRlljh77zPmMsn1niysAz1vRgX1OLdJ6RCNpBZElVuq3979NRowiBO3gO/AcoMI4D9A/BX9W
 IPYbCWUBrlLpDwrF5RTnFF+NyuDouv6i/AYZlHJpwRS3CMm+5bjHdDG2LK9g6RpWRX1Y3qb9/zw
 qxMCN/WHap75kNYBCo3bE8JqP0GxEcQpBH1FJqRPxostIGbE3bjVlo+JFlNVYIXIKLVg5FtRdQO
 LHkjFslqH2ww7Ogm8IUKhyDUTU4qQvoNIJzFn3Rh/5aOp8vO+kMHKN9ajzB6gvRxdR5E3X+BLMK
 fQXo8WYRSZpTmcCBoUw==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22b218 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=0lX10UMfl8eVD4Y3y80A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXw2Ixv+SRj/h6
 9i+qrwiRcOgTODmFLdgwl1AdZZjeiLvkjZvQZoRWV0X12WgnfFnY9euAMDJYuEFJvupnHf5HB/k
 nqaBr2sI4hAadkV5Q01JNmNc8+rX8d0=
X-Proofpoint-ORIG-GUID: 70mfb18jxmw5xOzulXkIcAl0cvD95dmP
X-Proofpoint-GUID: 70mfb18jxmw5xOzulXkIcAl0cvD95dmP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On 12/7/26 11:35 AM, Anvesh Jain P wrote:
> Add a helper that registers a GLink subdevice from a named child node,
> while keeping the existing glink-edge lookup unchanged. This allows a
> remoteproc to register an additional GLink edge alongside the default and
> have both edges follow the normal subdevice lifecycle, including cleanup
> on probe failure and removal.
> 
> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
> ---

Sashiko has good feedback (the second comment)

https://sashiko.dev/#/patchset/20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4%40oss.qualcomm.com

Konrad
