Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581372;
	b=iwmKMdmoslVy2nVfW+IhR8AQACOzpoQjrkzlcOFqmUlPif88iU6oDqp5IlJh3AwEgFXp
	 FU39tm28eKf2m/fGvw+E5OZb6ZwpscCppOZ0WxhDLLC4mvkgRqRy6pEcyoMYSjQq5RRBL
	 BO7HAW+J3gE6hbqFU45nuvABId8QdCuxbo9U+oQ2WdPXCKYz6NSnbkHs2Hldxpo+LuJfs
	 V6XdWUAfhm+MguV1ELb82yN2eRAqZ3suO02ileDSlqzYa/ClIenycmTAg/JkHiLIhaG1z
	 E7fohoxMOSbt0edyPb5CqWAHpVH1nBUj0wWRU7xbqF+Bq8G+rsylkdyRSV63UCFLCTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J3EkfCgQYEfXWEn9bbN6Ms7qRkW3I4luLCUjHve9OxY=;
	b=F/leeN3n8weZXGe6luQfNPlXyKbSEAdR+GFSVLTh58FKxWSJ+Y19ZfuNAX7OYwVZHLIC
	 N6Dl81zSd9zCPG2E9TatZuBUHVy+q5Jy/uGEj87Uf0J75l5R4D+7ximaK0yfGFlGYE/PF
	 lhXC99tF2JJNM776Sr6hL48QCXUhXx0i99hnWpF5OncbBrTAJobiKArPE0l5nt8ZtUaCP
	 lOBCoplDz84vqgPi5+bj0WtQSOEggIZnP2MEvX+gXZp0I625l9+qM4ZEYLZJJov7x4nAI
	 Jj3pmCylvpyd1H4Pc4yA7a3neRilugN+JkKJQflwhIYuUuAQaKoQ360ew8pLBfQUYNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b7YVr/na";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkDmU16o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D569B606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D569B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b7YVr/na;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkDmU16o
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwMp1470330
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:09:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J3EkfCgQYEfXWEn9bbN6Ms7q
	RkW3I4luLCUjHve9OxY=; b=b7YVr/naW19p98S+Dc624rY7Kpp13EgglCxHOtQW
	ac6ZuiO5x3z1Iclnm0S+bvGeEiSXa+SzausvfBONduN6ojyQA0sY5J1GC1QItbNR
	Xj0noH6sCmJvGTcawTNou1pUlioHXQlsvvTtK0MSdk6r3iC4yhOPoW+XAnrXdDxc
	SmTpBFrtWagK+0pHipnWfFh2b5X4fGb5RUqsoH1T/FXVYQF7307Iy7FXXp8NHb04
	640rDxwzicZOnoO5HKAlhmyf49PO2zs1aXpOXNd5Jj0w22GV+dfD9SUwGmgu/YFK
	G55ZTxuX6dg+O3nhLR+PyQdOgScLO1mdbeyfRhPBONHYHw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59913-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:09:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so4048578eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797581370; x=1798186170; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J3EkfCgQYEfXWEn9bbN6Ms7qRkW3I4luLCUjHve9OxY=;
        b=PkDmU16om1UcKYGWFNqIBIBw0XSWtqjWtxxRAVVlJ4eDi8C0j8Cf3ewXjo+fJrgbI3
         uuPyzwKOi5HYzgxAp9j+S0vy3lhrYYBlT0NnWNomvZJZ7o7idP7J2Bqkh+dinJT58zDu
         NSqG0WAeGMDP3svh3VM15icf25Cv9XqVhVAWn5BZCgvSYtt8c24BuZuuE7LfM7wWh4do
         1qhCWEpI1F2sYFtBeaAIXw7BKS9y/IonGMQoD/7vzCOrABIU0/p8hCCn1uzzEnohpDGR
         xGXATPjhH2R5kFHBsyHZ5XfdlU9zB+t3DoKltjAxSD8RrctemB7B22y0BmdVDFfTzYP7
         R5hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797581370; x=1798186170;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3EkfCgQYEfXWEn9bbN6Ms7qRkW3I4luLCUjHve9OxY=;
        b=SK4ML4/XROpIYlAxXbS31ufe2UQCpjq8wH8du6yfdYC0R3TKEfxYEMf2IAoflldRTY
         dw+3u3SSMCvshxqK7uX6jz/8GjWEQ95BnWtghgHU5CH+wyPJ0KWpx5ZnFXyD1K9n9YQu
         Um5KEimkCu9BuIq3qhMc7gNm2m8BxHSzr+Xtr2QcOtaZOWRfvQE6q+3nCSWfmJeG7AVK
         M4+8jviKqJky/Qr8e35Uc8Hy5t2NDJKPyGSRQAMtFP72wD0amd9Wf4r2scXpDFAJAu8I
         JuJ5HonOZ8QzC+pTdTKJMLZR+tf4/OhGdP5PwjJlvNJ9bhlO890T7zg4QAJ6sgzK7HEH
         TTJQ==
X-Forwarded-Encrypted: i=1; AL+hErF9Ig7k4T/fbUH0sd5Py0Dkflo9vcJpHHb8CqOocYIuL9GRBHOhZ83Y03bWJi8Y0X6fjZVRKfpyDRsRYxij@vger.kernel.org
X-Gm-Message-State: AB4q+uFeZ6a4SltdI0I0DY3KkZJUhuu8LCv21iQgb1yqlRW0/Lzfn/HQ
	pMWU4/YkljsVgD63kn4nJoVWvaMzOrhxrK8Ch+bx7GAkp6bwr/jDzEmBoffp554Y4nFPz7cuWp5
	8NDBDjAvwaWUirqDqgBNjwQZHZBpkcK4DbWEhO3sGVLG0rNDqYdlwPGjt26xH4YiwoOPY
X-Gm-Gg: AZFdTZeYQtzwJI+B2Gbf2yzP6o/zhGbE81rL5QPIY9Jkc0++vc//nfExlkFGKlc8Xhq
	Lhhf4bfcknScR966skWLDHPWoWtlmvqy7K9CKj5lsThBBa5Hfbqp3XyuKwBjRVSCpjBOdNZdCSH
	Qreqbuhi81lbi+ZzFz2hZ3L3LNB5o1p8g03NRmw1sYIP/svDadJrWyNvgE3Bpeqm/+mT2ut5jil
	JnybphAqPArqRweZBwKjoY/kob28Z2ryPxvIaOAUd2o1goUeFo7GfhoR+TBSyiyNV5/u519g9Qb
	xcVJn0/iu391kogveCzxfcqt5RlbIz8D0lcXB+HiTX0PeUSyfXx+mmn+y6aBwHzASizq8dqDZDh
	TznMJqWlHkOLQCohDByLdc9P1OngJ3HL3E4yyCIm3FETse7To4DetDFnRNBcwX+ZUj07OOPhEOo
	o859znxMYPij0iotXra+MH3i6nRg==
X-Received: by 2002:a05:7300:cb14:b0:386:688:7f25 with SMTP id 5a478bee46e88-38a725ea862mr7098659eec.18.1797581370363;
        Fri, 18 Dec 2026 00:09:30 -0800 (PST)
X-Received: by 2002:a05:7300:cb14:b0:386:688:7f25 with SMTP id 5a478bee46e88-38a725ea862mr7098601eec.18.1797581369630;
        Fri, 18 Dec 2026 00:09:29 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm20478038eec.18.2026.12.18.00.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:09:29 -0800 (PST)
Date: Fri, 18 Dec 2026 16:09:23 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v7 2/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <ayTqM_SnHGGYUEXX@QCOM-aGQu4IUr3Y>
References: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
 <20261211041204.948381-3-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211041204.948381-3-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMiBTYWx0ZWRfX93sv49zDlpCh
 NqN1wL7nJ2wb9AaDrJPj+A06/eHAnx2BLNquZge1kW3dARN+9yqphe6dGjd1Wqu36ERru9RC3P9
 +W9pYE0e2MlA9tTBEWVwSTihJlacQ0QZ6SRSFu94EEcxLsVB9kJuAuK8VFrf9eHrhqtHChYsgFT
 gEpzaaaOxsLNbpWDInmUvMXc9uNooN3TDHL5z4eGGwyVD/KNtwkqeMV2P1yZF0ZfJZXudAZ53QU
 2kV9G4LUf0F70jkxEvVkU5WMmF8A8ykUsNK570i6qVwyORjg5/X9V5TUOJluip5Ety13DBB9zHl
 BUu7hb4g/GT3BiYZ95xXm4v9TmxYH1gRlvxd2Kg2DqLI2/TFj3yfCAK/x0S5r7Jjxzg3b9uYweN
 +25asgYUhXeZoEThCjCxMuaZzlXAJE0B1DJeVRKZI6eyaTQ9vpREm7upSkXSR2N0jvz5zrYI2lz
 qUiurnn8Sqb05hSH9CA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMiBTYWx0ZWRfXzSYmL9hn8f3f
 iJhI0qO9c3glcA9jGSrQVv9fi6RbDxZr8LGdHHsNUOrKAsbjiUtcx9+LsiJAgWstm8HkvLAv6WS
 nUrZosB0wWuN6eJJOkCqB5q84jH7JS8=
X-Proofpoint-ORIG-GUID: AEZRG_r31xrnJ7G7t6ZV4f6YqXm2cP1N
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ea3b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ddVm0dDPKpXkE993MjIA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: AEZRG_r31xrnJ7G7t6ZV4f6YqXm2cP1N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180032

On Fri, Dec 11, 2026 at 12:12:02PM +0800, Shawn Guo wrote:
> From: Jie Gan <jie.gan@oss.qualcomm.com>
> 
> Add the CoreSight trace topology for the Qualcomm Nord SoC: CTCU, STM,
> TPDM/TPDA sources and aggregators, funnels, replicators, TMC ETR/ETF
> sinks, TNoC/ITNoC nodes and per-subsystem CTIs. This wires up trace
> sources for SOCCP, BCV/IMH/DPM, GCC, QM, DL_NOC, the CDSP NSP0-3
> clusters, DLMM, EVA, MDSS0/1, LPASS and the AOSS SWAO priority TPDMs,
> plus the DDR0-3 channel and LLCC TPDMs, all funneled through the
> tn_ag aggregator into the main CoreSight funnel and out to the AOSS
> sink.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/nord.dtsi | 3077 ++++++++++++++++++++++++++++
>  1 file changed, 3077 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index ed6ef7bdc496..8ea5196d35ad 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[...]

> +	tpdm-nsp2-cdsp-llm {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp2_cdsp_llm";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp2_tpdm0_out: endpoint {
> +					remote-endpoint = <&nsp2_tpda_in0>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-nsp2-cdsp-llm2 {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp2_cdsp_llm2";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp2_tpdm1_out: endpoint {
> +					remote-endpoint = <&nsp2_tpda_in1>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-nsp3-cdsp-llm {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp3_cdsp_llm";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp3_tpdm0_out: endpoint {
> +					remote-endpoint = <&nsp3_tpda_in0>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-nsp3-cdsp-llm2 {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp3_cdsp_llm2";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp3_tpdm1_out: endpoint {
> +					remote-endpoint = <&nsp3_tpda_in1>;
> +				};
> +			};
> +		};
> +	};

I would like to add labels for these nsp2/2 tpdm nodes, so that they can
be disabled for SKU-AD with label referencing. Will send v8 for that.

Shawn
